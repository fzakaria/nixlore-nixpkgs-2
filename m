From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 14:03:14 +0000
Message-ID: <254813.rc1367020412@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367020412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -1,85 +1,51 @@
> [...]
>  
> -  # nix propagates the *.dev outputs of buildInputs for static builds, but that is non-sense for an
> -  # executables only package
> -  postFixup = ''
> -    find -type f -exec remove-references-to -t ${bash.dev} \
> -      -t ${libsodium.dev} {} \;
> -  '';
> +  postInstall = "installManPage doc/rosenpass.1";

```suggestion
  postInstall = ''
    installManPage doc/rosenpass.1
  '';
```
