From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Wed, 09 Jun 2021 19:58:13 +0000
Message-ID: <120260.rc648640214@nixpkgs.nixlore.dev>
In-Reply-To: <120260.rc643028549@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev> <120260.rc643028549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#discussion_r648640214
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -674,6 +675,25 @@ rec {
> [...]
> +       => 1.2
> +       toFloat "-4.2"
> +       => -4
> +       toFloat "1"
> +       => error: Could not convert 1 to float.
> +  */
> +  # Obviously, it is a bit hacky to use fromJSON this way.
> +  toFloat = str:

@Infinisil (or somebody else), could you maybe approve this addition to `lib/strings.nix`
