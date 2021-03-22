From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-import: fix, convert to buildPythonApplication
Date: Mon, 22 Mar 2021 09:12:31 +0000
Message-ID: <117165.rc598537085@nixpkgs.nixlore.dev>
In-Reply-To: <117165.patch.40b9f4ef8777@nixpkgs.nixlore.dev>
References: <117165@nixpkgs.nixlore.dev> <117165.patch.40b9f4ef8777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117165#discussion_r598537085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/import.nix b/pkgs/tools/security/pass/extensions/import.nix
> @@ -22,26 +16,39 @@ in stdenv.mkDerivation rec {
> [...]
> +  postCheck = ''
> +    $out/bin/pimport --list-exporters --list-importers
>    '';
>  
>    meta = with lib; {
>      description = "Pass extension for importing data from existing password managers";
>      homepage = "https://github.com/roddhjav/pass-import";
> +    changelog = "https://github.com/roddhjav/pass-import/blob/master/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/roddhjav/pass-import/blob/v${version}/CHANGELOG.rst";
```
