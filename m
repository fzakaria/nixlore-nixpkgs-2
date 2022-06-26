From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Sun, 26 Jun 2022 21:10:59 +0000
Message-ID: <175335.rc906871217@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc906807045@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc906807045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r906871217
X-GitHub-Login: aanderse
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

My *suggestion* would be to generate the secret if `keyPath` remains `null`, storing the key in the `StateDirectory` which your `DynamicUser` has access to. If the configuration specifies a `keyFile` then you could use `LoadCredential` to access the file... though the exact details of that I can't speak to because I'm not familiar with `loki`. Note that `LoadCredential` will pass you the new path of the secret via environment variable, something like `${CREDENTIALS_DIRECTORY}/keyfile`, which is determined at **runtime**. You would need to understand what `loki` is capable of to determine the best way to integrate `LoadCredential`.

Keep in mind this is just my suggestion. :smile:
