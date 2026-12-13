From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guile_3_0, chicken, erlang, neovim-unwrapped and 3 more: fix shebangs and enable strictDeps
Date: Sun, 13 Dec 2026 21:03:38 +0000
Message-ID: <602004.rc4906216866@nixpkgs.nixlore.dev>
In-Reply-To: <602004.patch.a23884e97177@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev> <602004.patch.a23884e97177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004#discussion_r4906216866
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213210338.wbWCQDm3lR85CNQY59DOa2StlSociJpo2fZIWQstHzc@z>

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -127,6 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
> +
> +    # guile-config and guile-snarf run on the build platform

```suggestion
  ''
  # guile-config and guile-snarf run on the build platform
  + ''
```
