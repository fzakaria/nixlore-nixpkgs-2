From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Thu, 28 Apr 2022 14:17:12 +0000
Message-ID: <170569.rc860947227@nixpkgs.nixlore.dev>
In-Reply-To: <170569.rc859825912@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev> <170569.rc859825912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#discussion_r860947227
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://harelang.org";
> +    description =
> +      "Systems programming language designed to be simple, stable, and robust";
> +    maintainers = with maintainers; [ ninjin ];
> +    license = licenses.gpl3Only; # Standard library is mpl20.
> +    # Linux aarch64 and riscv64 also supported, but maintainer unable to test.
> +    platforms = [ "x86_64-linux" ];

I am aware of this, but I have a personal policy to *only* maintain software that I use, for platforms I can test, and which I follow the upstream closely enough to spot severe issues. My reasoning is that when a user installs a package that I maintain I want them to *know* that it is properly supported, that they can trust that the program works as intended, and that the maintainer can address any issues they encounter – plus a severe personal disappointment in the past in maintainers that have failed to do this. This is what I do for all Nixpkgs and would greatly appreciate if this could be the case here as well. If others with access to these platforms are willing to contribute I would be honoured to maintain this package together with them.
