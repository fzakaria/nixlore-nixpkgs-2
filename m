From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Wed, 16 Dec 2020 10:20:44 +0000
Message-ID: <106858.c746044171@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-746044171
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 I did it by checking out nixpkgs at the parent commit of ef050bc3d18d4c72da4ba238fccbf0d82565eeb9, and manually making changes like this:
```diff
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -110,7 +110,7 @@ assert withCryptsetup ->
 let
   wantCurl = withRemote || withImportd;
 
-  version = "246.6";
+  version = "246-1196-g5e0534f1c1";
 in
 stdenv.mkDerivation {
   inherit version pname;
@@ -121,7 +121,7 @@ stdenv.mkDerivation {
     owner = "systemd";
     repo = "systemd-stable";
     rev = "v${version}";
-    sha256 = "1yhj2jlighqqpw1xk9q52f3pncjn47ipi224k35d6syb94q2b988";
+    sha256 = "1wpqw9cwn54q12ivxkq3caw19pdh71c9db4sgkhzkq54s9vyyp8d";
   };
 
   # If these need to be regenerated, `git am path/to/00*.patch` them into a
```
while running `git bisect` in a separate checkout of systemd that served no purpose except to tell me which commits to try next. The version is formatted using `git describe`, which works because this derivation passes `rev = "v${version}"` to `fetchFromGitHub`. Other derivations may require different strategies.

(The reason it took a day is that changing systemd forces hundreds of packages used in the test’s closure to be rebuilt in each iteration, including spidermonkey(?!!).)
