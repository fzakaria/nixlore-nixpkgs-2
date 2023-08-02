From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gping: 1.13.1 -> 1.14.0
Date: Wed, 02 Aug 2023 14:21:43 +0000
Message-ID: <246733.rc1281980736@nixpkgs.nixlore.dev>
In-Reply-To: <246733.patch.6baffa029e49@nixpkgs.nixlore.dev>
References: <246733@nixpkgs.nixlore.dev> <246733.patch.6baffa029e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246733#discussion_r1281980736
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
> @@ -9,21 +9,25 @@
> [...]
> +  cargoHash = "sha256-FTiNxCoEe/iMz68F1CpJHypgrhn4WwwWowuN9I1rl6E=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
>  
>    nativeCheckInputs = lib.optionals stdenv.isLinux [ iputils ];
>  
> +  postInstall = ''
> +    install -D gping.1 -t $out/share/man/man1

please use `installManPage` instead, you would also need to add `installShellFiles` to `nativeBuildInputs`

```suggestion
    installManPage gping.1
```
