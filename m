From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grocy cannot save manuals for equipment
Date: Thu, 02 Sep 2021 17:03:35 +0000
Message-ID: <136486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136486
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Grocy does not properly save manuals for equipment

The issue appears to be introduced by [this line](https://github.com/NixOS/nixpkgs/blob/07b51f58df6042e0baaff5e10b0ca389f2cac1fe/pkgs/servers/grocy/0001-Define-configs-with-env-vars.patch#L55) in a patch applied by nixpkgs.

Changing that hunk to:

```
--- a/services/FilesService.php
+++ b/services/FilesService.php
@@ -10,7 +10,7 @@ class FilesService extends BaseService
 
 	public function __construct()
 	{
-		$this->StoragePath = GROCY_DATAPATH . '/storage';
+		$this->StoragePath = getenv('GROCY_STORAGE_DIR');
 		if (!file_exists($this->StoragePath))
 		{
 			mkdir($this->StoragePath);
```

Fixes the issue.  I'm not currently setup for making a PR, I'm a bit busy, but I wanted an issue for other people to find if they run into the problem.

### Steps to reproduce

1. Enable grocy in nixos configuration
2. login (admin/admin is default)
3. Create a new piece of equipment and attach a PDF manual to it
4. Try to download manual; it will fail

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2796.110a2c9ebbf (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(aidenn): `""`
 - channels(root): `"nixos-21.05.2796.110a2c9ebbf, nixos-unstable-21.11pre291991.ea7d4aa9b82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136486
