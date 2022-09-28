From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Wed, 28 Sep 2022 02:59:55 +0000
Message-ID: <173225.rc981895242@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.16f8a4b3e70f@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.16f8a4b3e70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r981895242
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "chipsalliance";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-CliKU2WM8B9012aDcS/mTyIf+JcsVsc4uRRi9+FRWbM=";
> +    fetchSubmodules = true;
> +  };
> +

There is something strange [going on in darwin](https://github.com/NixOS/nixpkgs/pull/173225/checks?check_run_id=8585878593) where it fails to compile as capnp does not seem to find the biuld prefix and then does not produce the generated file. Maybe something different going on on that platform with symbolic links ?

I suggest that we attempt to add this and see if that makes compilation on Darwin happy.

```suggestion
  prePatch = ''                                                                                                                                                                                               
     substituteInPlace CMakeLists.txt --replace \                                                                                                                                                             
       'capnp compile' \                                                                                                                                                                                      
       'capnp compile --src-prefix=''${GENDIR}/..'                                                                                                                                                            
  '';

```
