From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: init at 1.0.1
Date: Sun, 17 Jan 2021 21:08:59 +0000
Message-ID: <105895.rc559238692@nixpkgs.nixlore.dev>
In-Reply-To: <105895.rc540769565@nixpkgs.nixlore.dev>
References: <105895@nixpkgs.nixlore.dev> <105895.rc540769565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105895#discussion_r559238692
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/snowmachine/default.nix b/pkgs/applications/snowmachine/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1v385hhxy2a8vx5p0fhn0di8l4qfpb0a86j6nwsg0aw6ngb09qf1";
> +  };
> +
> +  buildInputs = [ setuptools-git ];
> +  propagatedBuildInputs = [ click colorama ];
> +

The package does not contain any tests. I added `pythonImportsCheck`:
```diff
commit ae0e0d21cfeaf977b38a316988f23330c948d882
Author: Jonathan Strickland <djanatyn@gmail.com>
Date:   Sun Jan 17 16:06:20 2021 -0500

    snowmachine: add pythonImportsCheck
    
    Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

diff --git a/pkgs/applications/snowmachine/default.nix b/pkgs/applications/snowmachine/default.nix
index d34f46d7d0d..01c8d050fdc 100644
--- a/pkgs/applications/snowmachine/default.nix
+++ b/pkgs/applications/snowmachine/default.nix
@@ -12,6 +12,9 @@ buildPythonPackage rec {
   buildInputs = [ setuptools-git ];
   propagatedBuildInputs = [ click colorama ];
 
+  doCheck = false;
+  pythonImportsCheck = [ "click" "colorama" ];
+
   meta = with lib; {
     description = "A python script that will make your terminal snow";
     homepage = "http://github.com/sontek/snowmachine";

```
