From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Tue, 20 Dec 2022 13:32:19 +0000
Message-ID: <206805.c1359354218@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1359354218
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for providing the examples; though now I am slightly more confused about what is going on. :S

```
112-      ''
113:        echo 'Section "Files"' >> $out
114-        echo $fontpath >> $out
115-
116-        for i in ${toString fontsForXServer}; do
117-          if test "''${i:0:''${#NIX_STORE}}" == "$NIX_STORE"; then
118-            for j in $(find $i -name fonts.dir); do
119-              echo "  FontPath \"$(dirname $j)\"" >> $out
120-            done
121-          fi
122-        done
123-
124-        for i in $(find ${toString cfg.modules} -type d); do
125-          if test $(echo $i/*.so* | wc -w) -ne 0; then
126-            echo "  ModulePath \"$i\"" >> $out
127-          fi
128-        done
129-
130-        echo '${cfg.filesSection}' >> $out
131-        echo 'EndSection' >> $out
132-        echo >> $out
133-
134-        echo "$config" >> $out
135-      ''; # */
```

Could you try setting the following options to include your modules / fonts of the good config?

```
239:      modules = mkOption {
240-        type = types.listOf types.path;
241-        default = [];
242-        example = literalExpression "[ pkgs.xf86_input_wacom ]";
243-        description = lib.mdDoc "Packages to be added to the module search path of the X server.";
244-      };
```

```
53-    fonts = {
54-
55-      # TODO: find another name for it.
56:      fonts = mkOption {
57-        type = types.listOf types.path;
58-        default = [];
59-        example = literalExpression "[ pkgs.dejavu_fonts ]";
60-        description = lib.mdDoc "List of primary font paths.";
61-      };
````

Though, what weirds me out is that I don't understand how the `Section "Files"` header and `EndSection` footer could be missing altogether even if `modules` or `fonts.fonts` are null or misconfigured.
