From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: init
Date: Tue, 02 Jun 2020 11:20:28 +0000
Message-ID: <89327.rc433801725@nixpkgs.nixlore.dev>
In-Reply-To: <89327.patch.642e9916c6f7@nixpkgs.nixlore.dev>
References: <89327@nixpkgs.nixlore.dev> <89327.patch.642e9916c6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89327#discussion_r433801725
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    baseUrl = mkOption {
> +      type = types.str;
> +      description = "Public-facing endpoint that can receive webhooks.";
> +    };
> +
> +    config = mkOption {
> +      type = types.attrs;

Multiple definitions of attrs are apparently not merged properly. [According to @Infinisil, `types.uniq types.attr` might be appropriate](https://logs.nix.samueldr.com/nixos-dev/2020-06-02#3549491;) to prevent that merging.
