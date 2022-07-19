From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-cli: drop nix store path from config
Date: Tue, 19 Jul 2022 07:59:16 +0000
Message-ID: <182064.patch.b693869ccadf@nixpkgs.nixlore.dev>
In-Reply-To: <182064@nixpkgs.nixlore.dev>
References: <182064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182064/commits/b693869ccadf2f042bfd64f152ce49073e52e092
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the initial configuration the tool populates ~/.aws/config.
This leads to hard coded nix store paths in the config.
Workaround: `aws-sso config-profiles` to regenerate ~/.aws/config
after every version bump.
The patch removes nix store path from the config and makes the upgrade
process slightly smoother.
---
 pkgs/tools/admin/aws-sso-cli/default.nix           |  2 ++
 pkgs/tools/admin/aws-sso-cli/dropfullbinpath.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/admin/aws-sso-cli/dropfullbinpath.patch

diff --git a/pkgs/tools/admin/aws-sso-cli/default.nix b/pkgs/tools/admin/aws-sso-cli/default.nix
index e248244204e7..13ca087a4a4c 100644
--- a/pkgs/tools/admin/aws-sso-cli/default.nix
+++ b/pkgs/tools/admin/aws-sso-cli/default.nix
@@ -18,6 +18,8 @@ buildGoModule rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  patches = [ ./dropfullbinpath.patch ];
+
   postInstall = ''
     mv $out/bin/cmd $out/bin/aws-sso
     wrapProgram $out/bin/aws-sso \
diff --git a/pkgs/tools/admin/aws-sso-cli/dropfullbinpath.patch b/pkgs/tools/admin/aws-sso-cli/dropfullbinpath.patch
new file mode 100644
index 000000000000..dc11044b4a3b
--- /dev/null
+++ b/pkgs/tools/admin/aws-sso-cli/dropfullbinpath.patch
@@ -0,0 +1,13 @@
+diff --git a/cmd/config_profiles_cmd.go b/cmd/config_profiles_cmd.go
+index daca7b0..1f4b3dd 100644
+--- a/cmd/config_profiles_cmd.go
++++ b/cmd/config_profiles_cmd.go
+@@ -30,7 +30,7 @@ const (
+ 	AWS_CONFIG_FILE = "~/.aws/config"
+ 	CONFIG_TEMPLATE = `{{range $sso, $struct := . }}{{ range $arn, $profile := $struct }}
+ [profile {{ $profile.Profile }}]
+-credential_process = {{ $profile.BinaryPath }} -u {{ $profile.Open }} -S "{{ $profile.Sso }}" process --arn {{ $profile.Arn }}
++credential_process = aws-sso -u {{ $profile.Open }} -S "{{ $profile.Sso }}" process --arn {{ $profile.Arn }}
+ {{ range $key, $value := $profile.ConfigVariables }}{{ $key }} = {{ $value }}
+ {{end}}{{end}}{{end}}`
+ )
