From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Sun, 26 Jun 2022 21:14:47 +0000
Message-ID: <175335.rc906871535@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc906807045@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc906807045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r906871535
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,161 @@
> [...]
> +                description = ''
> +                  Specify a `.loki` address and an optional ip range to use as an exit broker.
> +                  See <link xlink:href="http://probably.loki/wiki/index.php?title=Exit_Nodes"/> for
> +                  a list of exit nodes.
> +                '';
> +              };
> +
> +              keyfile = mkOption {

> My _suggestion_ would be to generate the secret if `keyPath` remains `null`

Oh, but a keyfile isn't *necessary* for Lokinet to work. It just basically allows Lokinet to keep the same .loki address each time Lokinet is restarted. It's useful e.g. when you're hosting a hidden service.
