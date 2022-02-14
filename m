From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 19:11:56 +0000
Message-ID: <158605.rc806159154@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806120730@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806120730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806159154
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +169,497 @@ in {
> [...]
> +                    description = ''
> +                      Whether to enable TLS on the listener socket.
> +                    '';
> +                  };
> +
> +                  x_forwarded = mkOption {
>                      type = types.bool;
> +                    default = false;

People who set this should be highly aware, that they allow anyone, who can reach synapse directly, to spoof IP addresses. I'm hesistant to include implicit behaviour when it comes with strings like these attached.
