From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump Roon-Server to latest version and fix bug
Date: Sat, 11 Jul 2020 17:45:20 +0000
Message-ID: <92945.rc453217814@nixpkgs.nixlore.dev>
In-Reply-To: <92945.rc453213239@nixpkgs.nixlore.dev>
References: <92945@nixpkgs.nixlore.dev> <92945.rc453213239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92945#discussion_r453217814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>      sed -i '/ln -sf/ d' Server/RoonServer
>      mkdir -p $out/opt
>      mv * $out/opt
> +    ln -s ${zlib}/lib/libz.so.1.2.11 $out/opt/RoonMono/lib/libz.so.1

If the code above worked for you, why not simply this instead?
```bash
     ln -s ${zlib}/lib/libz.so.1 $out/opt/RoonMono/lib/libz.so.1
```
