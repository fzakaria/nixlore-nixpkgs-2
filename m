From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mswatch: init at unstable-2018-11-21
Date: Fri, 30 Jun 2023 16:43:30 +0000
Message-ID: <239140.rc1248079360@nixpkgs.nixlore.dev>
In-Reply-To: <239140.rc1248040673@nixpkgs.nixlore.dev>
References: <239140@nixpkgs.nixlore.dev> <239140.rc1248040673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239140#discussion_r1248079360
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mswatch/default.nix b/pkgs/applications/networking/mailreaders/mswatch/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "mswatch";
> +  # Stable release won't compile successfully
> +  version = "unstable-2018-11-21";
> +
> +  src = fetchzip {
> +    url = "https://sourceforge.net/code-snapshots/svn/m/ms/mswatch/code/mswatch-code-r369-trunk.zip";
> +    hash = "sha256-czwwhchTizfgVmeknQGLijYgaFSP/45pD2yhDKj5BKw=";
> +  };

The link works, because I did the thing and re-generated that snapshot via the link above when I wrote my review.
I got http/404s before that and was very confused.

I can't say for sure if that's just a one-off error.
But the two other packages[^1][^2] using `https://sourceforge.net/code-snapshots/*` are not `svn`, so this might very well be specific to `svn`.

[^1]: https://github.com/NixOS/nixpkgs/blob/b0fd86580bff587d81f6d2563edaebc80ac11e01/pkgs/tools/graphics/enblend-enfuse/default.nix#L24
[^2]: https://github.com/NixOS/nixpkgs/blob/2b73d5c230df157acc8498e033a55978586af052/pkgs/applications/misc/audio/sox/default.nix#L43
