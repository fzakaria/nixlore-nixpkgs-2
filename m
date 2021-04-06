From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-import: fix, convert to buildPythonApplication
Date: Tue, 06 Apr 2021 01:09:54 +0000
Message-ID: <117165.rc607421560@nixpkgs.nixlore.dev>
In-Reply-To: <117165.patch.40b9f4ef8777@nixpkgs.nixlore.dev>
References: <117165@nixpkgs.nixlore.dev> <117165.patch.40b9f4ef8777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117165#discussion_r607421560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/import.nix b/pkgs/tools/security/pass/extensions/import.nix
> @@ -22,26 +17,43 @@ in stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      name = "pass-import-pr-138-pimport-entrypoint.patch";
> +      url = "https://github.com/roddhjav/pass-import/commit/ccdb6995bee6436992dd80d7b3101f0eb94c59bb.patch";
> +      sha256 = "sha256-CO8PyWxa4eLuTQBB+jKTImFPlPn+1yt6NBsIp+SPk94=";
> +    })
> +  ];
> +
> +  propagatedBuildInputs = with pythonPackages; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
