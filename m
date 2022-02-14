From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 19:36:37 +0000
Message-ID: <158605.rc806176784@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806133477@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806133477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806176784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +169,497 @@ in {
> [...]
> -        type = types.lines;
> -        default = "";
> -        description = ''
> -          Extra config options for matrix-synapse.
> -        '';
>        };
> +
>        extraConfigFiles = mkOption {

Wow, that's annoying then and makes secret handling so much more complicated. In an idal world we could nudge upstream to support paths for secret values, especially with use cases like sharing a secret between synapse and coturn.

Is there anything we can do about this now? I don't think this is a regression, is it?
