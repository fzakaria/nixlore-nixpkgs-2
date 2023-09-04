From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 14:31:25 +0000
Message-ID: <253113.rc1315014828@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314676194@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314676194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1315014828
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, nss
> +, libdrm
> +, mesa
> +, alsa-lib
> +, xdg-utils
> +, systemd
> +}:
> +stdenv.mkDerivation (final: {

Yes it's fine if you're unaware about the convention, especially that this one is fairly new, that's why reviews exist ;)

But I don't think shortening text is a good reason. Every package that I've seen using this pattern always named the argument finalAttrs. Consistency is a good thing since if you read someone else's package and see "finalAttrs" you immediately know what it is. If each people instead used their own names, then it will each time be a different one and it makes code hard to read.
