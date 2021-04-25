From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 5.2.1 -> 6.1.2
Date: Sun, 25 Apr 2021 15:50:53 +0000
Message-ID: <120224.rc619836397@nixpkgs.nixlore.dev>
In-Reply-To: <120224.rc619790560@nixpkgs.nixlore.dev>
References: <120224@nixpkgs.nixlore.dev> <120224.rc619790560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120224#discussion_r619836397
X-GitHub-Login: justinas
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

Thanks! I only ran a test equivalent to the built in `$ teleport version`, but you are right, web assets were not present in the binary.

Teleport 7 (future release) seems to use the [embed](https://golang.org/pkg/embed/) package instead of this "appended zip" weirdness so I'll try to clean up the process whenever that comes.
