From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: expose optional scp support
Date: Fri, 12 Nov 2021 16:59:06 +0000
Message-ID: <136006.rc748444847@nixpkgs.nixlore.dev>
In-Reply-To: <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
References: <136006@nixpkgs.nixlore.dev> <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136006#discussion_r748444847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dropbear/default.nix b/pkgs/tools/networking/dropbear/default.nix
> @@ -12,24 +31,33 @@ stdenv.mkDerivation rec {
> [...]
> +  dontDisableStatic = enableStatic;
>    configureFlags = lib.optional enableStatic "LDFLAGS=-static";
>  
> -  CFLAGS = "-DSFTPSERVER_PATH=\\\"${sftpPath}\\\"";
> +  buildInputs = [ zlib ] ++ lib.optionals enableStatic [ glibc.static zlib.static ];
> +
> +  CFLAGS = lib.pipe (attrNames dflags) [
> +    (map (name: "-D${name}=\\\"${dflags.${name}}\\\""))

```suggestion
    (builtins.map (name: "-D${name}=\\\"${dflags.${name}}\\\""))
```
