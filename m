From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Mon, 17 May 2021 21:49:27 +0000
Message-ID: <123046.rc633890696@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633876572@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633876572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r633890696
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,251 @@
> [...]
> +    # Needs to connect to redis
> +    # PrivateNetwork = true;
> +    PrivateTmp = true;
> +    PrivateUsers = true;
> +    ProcSubset = "pid";
> +    ProtectClock = true;
> +    # Breaks if the home dir of the user is in /home
> +    # ProtectHome = true;

I think `ProtectHome` has no benefit at all when used with `TemporaryFileSystem = "/:ro"` and `Bind*Paths`. We should remove the whole `ProtectHome` comment.
