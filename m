From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 28 Feb 2022 20:09:04 +0000
Message-ID: <158605.rc816214840@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501416@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r816214840
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +                Optional list of URL matches that the URL preview spider is
> +                denied from accessing.
> +              '';
> +            };
> +
> +            max_upload_size = mkOption {
> +              type = types.str;
> +              default = "50M";

This value was synced up with the upstream default: https://github.com/matrix-org/synapse/blob/develop/docs/sample_config.yaml#L985

I added a mention that a few default values were updated from upstreams settings and mentioned `max_upload_size` explicitly.

Fixed in [`9fc934e` (#158605)](https://github.com/NixOS/nixpkgs/pull/158605/commits/9fc934ebd6b1ab749be9b4258ebb7a8baf8afbd3)
