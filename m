From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.4.0 -> 0.5.2
Date: Fri, 04 Dec 2020 22:57:36 +0000
Message-ID: <103472.c739066481@nixpkgs.nixlore.dev>
In-Reply-To: <103472@nixpkgs.nixlore.dev>
References: <103472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103472#issuecomment-739066481
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have it working with the patch below. but I feel like there is a better way of doing it...
```patch
diff --git a/Makefile b/Makefile
index 77f5e61..98cbc11 100644
--- a/Makefile
+++ b/Makefile
@@ -23,7 +23,7 @@ aerc: $(GOSRC)
 		-o $@
 
 aerc.conf: config/aerc.conf.in
-	sed -e 's:@SHAREDIR@:$(SHAREDIR):g' > $@ < config/aerc.conf.in
+	cat config/aerc.conf.in > $@
 
 debug: $(GOSRC)
 	GOFLAGS="-tags=notmuch" \
diff --git a/commands/set.go b/commands/set.go
index cc6333e..d2cdd9d 100644
--- a/commands/set.go
+++ b/commands/set.go
@@ -57,7 +57,7 @@ func SetCore(aerc *widgets.Aerc, args []string) error {
 		return err
 	}
 
-	if err := config.LoadConfig(new_file); err != nil {
+	if err := config.LoadConfig(new_file, "NO_SHAREDIR_TO_SET"); err != nil {
 		return err
 	}
 
diff --git a/config/config.go b/config/config.go
index 87d183a..ca182ec 100644
--- a/config/config.go
+++ b/config/config.go
@@ -288,7 +288,7 @@ func installTemplate(root, sharedir, name string) error {
 	return nil
 }
 
-func (config *AercConfig) LoadConfig(file *ini.File) error {
+func (config *AercConfig) LoadConfig(file *ini.File, sharedir string) error {
 	if filters, err := file.GetSection("filters"); err == nil {
 		// TODO: Parse the filter more finely, e.g. parse the regex
 		for _, match := range filters.KeyStrings() {
@@ -318,6 +318,7 @@ func (config *AercConfig) LoadConfig(file *ini.File) error {
 			config.Filters = append(config.Filters, filter)
 		}
 	}
+
 	if viewer, err := file.GetSection("viewer"); err == nil {
 		if err := viewer.MapTo(&config.Viewer); err != nil {
 			return err
@@ -421,6 +422,18 @@ func (config *AercConfig) LoadConfig(file *ini.File) error {
 		}
 	}
 
+	for i, filter := range config.Filters {
+		config.Filters[i].Command = strings.ReplaceAll(filter.Command, "@SHAREDIR@", sharedir)
+	}
+
+	for i, templateDir := range config.Templates.TemplateDirs {
+		config.Templates.TemplateDirs[i] = strings.ReplaceAll(templateDir, "@SHAREDIR@", sharedir)
+	}
+
+	for i, styleSetDir := range config.Ui.StyleSetDirs {
+		config.Ui.StyleSetDirs[i] = strings.ReplaceAll(styleSetDir, "@SHAREDIR@", sharedir)
+	}
+
 	if err := config.Ui.loadStyleSet(
 		config.Ui.StyleSetDirs); err != nil {
 		return err
@@ -470,6 +483,11 @@ func LoadConfigFromFile(root *string, sharedir string) (*AercConfig, error) {
 			return nil, err
 		}
 	}
+	if sec, err := file.GetSection("templates"); err == nil {
+		if key, err := sec.GetKey("template-dirs"); err == nil {
+			sec.NewKey("template-dirs", strings.ReplaceAll(key.String(), "@SHAREDIR@", sharedir))
+		}
+	}
 	file.NameMapper = mapName
 	config := &AercConfig{
 		Bindings: BindingConfig{
@@ -543,7 +561,7 @@ func LoadConfigFromFile(root *string, sharedir string) (*AercConfig, error) {
 	quit, _ := ParseBinding("<C-q>", ":quit<Enter>")
 	config.Bindings.AccountWizard.Add(quit)
 
-	if err = config.LoadConfig(file); err != nil {
+	if err = config.LoadConfig(file, sharedir); err != nil {
 		return nil, err
 	}
```
