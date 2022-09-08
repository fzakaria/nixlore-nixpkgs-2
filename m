From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Thu, 08 Sep 2022 17:01:26 +0000
Message-ID: <190312.rc966205560@nixpkgs.nixlore.dev>
In-Reply-To: <190312.r1101076921@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.r1101076921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r966205560
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/debian-hostname/default.nix b/pkgs/tools/networking/debian-hostname/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    make install BINDIR=$out/bin MANDIR=$out/share/man
> +  '';
> +
> +  meta = with lib; {
> +    description = "Collection of common network programs";
> +
> +    longDescription = ''
> +      utility to set/show the host name or domain name

Move this to `description` (with capital U). Long description can include lines 15 and 16 from [debian/control](https://sources.debian.org/src/hostname/3.23/debian/control/). You can also mention how is this version different from other implementations (the comment in your PR: `It offers a few more options (-I, -A).`).
