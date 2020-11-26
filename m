From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: Should propagate dependency on otool
Date: Thu, 26 Nov 2020 07:31:43 +0000
Message-ID: <103163.rc530820677@nixpkgs.nixlore.dev>
In-Reply-To: <103163.rc530734511@nixpkgs.nixlore.dev>
References: <103163@nixpkgs.nixlore.dev> <103163.rc530734511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103163#discussion_r530820677
X-GitHub-Login: nomeata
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

Am I accidentially getting involved in an internal style guide battle?

```
~/build/nixpkgs $ git grep -- --prefix|grep -F ' : '|wc -l
1178
~/build/nixpkgs $ git grep -- --prefix|grep -F '":"'|wc -l
197
```

:-)
