From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 5.2.1 -> 6.1.2
Date: Sun, 25 Apr 2021 10:19:18 +0000
Message-ID: <120224.rc619790560@nixpkgs.nixlore.dev>
In-Reply-To: <120224.patch.8e2d3f941e28@nixpkgs.nixlore.dev>
References: <120224@nixpkgs.nixlore.dev> <120224.patch.8e2d3f941e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120224#discussion_r619790560
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -1,35 +1,34 @@
> [...]
>    nativeBuildInputs = [ zip makeWrapper ];
>  
>    postBuild = ''
>      pushd .
> -    cd $NIX_BUILD_TOP/go/src/github.com/gravitational/teleport
>      mkdir -p build
>      echo "making webassets"
>      cp -r ${webassets}/* webassets/

You'll need to set `dontStrip = true;` to actually attach the webassets zip to the teleport binary. I'm surprised nobody has noticed this doesn't work, though... Maybe a difference between buildGoPackage/buildGoModule?
