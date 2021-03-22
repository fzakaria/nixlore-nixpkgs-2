From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Mon, 22 Mar 2021 09:44:42 +0000
Message-ID: <117073.rc598560136@nixpkgs.nixlore.dev>
In-Reply-To: <117073.rc598281090@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev> <117073.rc598281090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#discussion_r598560136
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
> @@ -150,45 +151,43 @@ stdenv.mkDerivation rec {
> [...]
> -  patches = [
> -    # Remove at next release, makes --prefix and --system work together
> -    (fetchpatch {
> -      url = "https://github.com/inspircd/inspircd/commit/b378b5087b41f72a1624ebb58990180e0b0140aa.patch";
> -      sha256 = "0c0fmhjbkfh2r1cmjrm5d4whcignwsyi6kwkhmcvqy9mv99pj2ir";
> -    })
> -  ];
> +  outputs = [ "bin" "lib" "man" "doc" "out" ];

I've seen that pattern sometimes of naming the default output `out` regardless of what is is and then doing some renaming, but it hardly matters. (I think in this case it'd even be `bin = "out"` bossibly?)
