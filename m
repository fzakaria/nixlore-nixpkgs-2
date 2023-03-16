From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pjsip: add darwin support
Date: Thu, 16 Mar 2023 21:11:39 +0000
Message-ID: <220884.rc1139363067@nixpkgs.nixlore.dev>
In-Reply-To: <220884.patch.004b7ede99d3@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev> <220884.patch.004b7ede99d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884#discussion_r1139363067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -65,13 +76,48 @@ stdenv.mkDerivation rec {
> [...]
> +    done
>    '';
> 
>    # We need the libgcc_s.so.1 loadable (for pthread_cancel to work)
>    dontPatchELF = true;
> 
> +  passthru.tests.python-pjsua2 = runCommand "python-pjsua2" { } ''
> +    ${python3.withPackages (pkgs: [ pkgs.pjsua2 ])}/bin/python -c "import pjsua2" > $out

```suggestion
    ${python3.withPackages (pkgs: [ pkgs.pjsua2 ]).interpreter} -c "import pjsua2" > $out
```
