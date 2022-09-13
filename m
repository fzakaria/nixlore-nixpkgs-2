From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 13 Sep 2022 21:04:01 +0000
Message-ID: <186316.rc970080894@nixpkgs.nixlore.dev>
In-Reply-To: <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r970080894
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
> @@ -11,20 +19,33 @@ let
> [...]
> +      # `napi-rs`, which isn't available in nixpkgs at the time of writing.
> +      # Because appservice-discord does not really make use of this library
> +      # anyway, we can snip it off to neutralise loading errors.
> +      postInstall = ''
> +        truncate -s0 index.js
> +      '';
> +    };
> +

All tests are passing with this, but I didn't try running the program on my
server. It would be nice if someone could try actually running the service with
this to confirm that this isn't breaking anything.
