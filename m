From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script breaks bind mounted files
Date: Fri, 04 Aug 2023 16:27:48 +0000
Message-ID: <247065.c1665884240@nixpkgs.nixlore.dev>
In-Reply-To: <247065@nixpkgs.nixlore.dev>
References: <247065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247065#issuecomment-1665884240
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hack 2: Disabling atomic writes during activation.

```patch
diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 54352a517a24..ead0ebbd2893 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -19,7 +19,7 @@ make_path("/var/lib/nixos", { mode => 0755 }) unless $is_dry;
 sub updateFile {
     my ($path, $contents, $perms) = @_;
     return if $is_dry;
-    write_file($path, { atomic => 1, binmode => ':utf8', perms => $perms // 0644 }, $contents) or die;
+    write_file($path, { atomic => 0, binmode => ':utf8', perms => $perms // 0644 }, $contents) or die;
 }

 sub nscdInvalidate {
```
