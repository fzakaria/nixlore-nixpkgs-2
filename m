From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rav1e: 0.3.4 -> 0.4.0-alpha // ffmpeg-full: re-enable rav1e
Date: Wed, 18 Nov 2020 19:17:24 +0000
Message-ID: <104122.rc526355571@nixpkgs.nixlore.dev>
In-Reply-To: <104122.patch.85513a7940d7@nixpkgs.nixlore.dev>
References: <104122@nixpkgs.nixlore.dev> <104122.patch.85513a7940d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104122#discussion_r526355571
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/rav1e/default.nix b/pkgs/tools/video/rav1e/default.nix
> @@ -2,17 +2,17 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0zwjg0sv504i1ahzfy2jgng6qwmyvcrvdrp4n3s90r4kvwjkv8xs";
> +    sha256 = "1fw1gxi8330kfhl9hfzpn0lcmyn5604lc74d6g6iadzz2hmv4mb9";
>    };
>  
> -  cargoSha256 = "1mfzshcbxky27nskxhcyrj99wd3v5f597ymgv7nb67lzp5lsyb24";
> -
> +  cargoPatches = [ ./cargo.patch ];

That patch shouldn't be necessary (we try to avoid adding huge patches to Nixpkgs for various reasons).
You can use the old implementation from before e3fa38ec16314ab4fedd0d6305d81079c55d5cba ;)

(And thanks btw, that compilation error was annoying... :o)
