From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: Should propagate dependency on otool
Date: Thu, 26 Nov 2020 02:13:31 +0000
Message-ID: <103163.rc530734511@nixpkgs.nixlore.dev>
In-Reply-To: <103163.patch.7c496a5fb4c8@nixpkgs.nixlore.dev>
References: <103163@nixpkgs.nixlore.dev> <103163.patch.7c496a5fb4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103163#discussion_r530734511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/macdylibbundler/default.nix b/pkgs/development/tools/misc/macdylibbundler/default.nix
> @@ -11,8 +11,15 @@ stdenv.mkDerivation {
> [...]
>  
> +  buildInputs = [ makeWrapper ];
> +
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/dylibbundler \
> +      --prefix PATH : "${cctools}/bin"

```suggestion
      --prefix PATH ":" "${cctools}/bin"
```
