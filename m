From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Tue, 18 May 2021 08:33:15 +0000
Message-ID: <123046.rc634164189@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633876572@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633876572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r634164189
X-GitHub-Login: Flakebi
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

From the systemd.exec manpage (modified to make this snippet understandable on its own):
> Setting `ProtectHome` to "yes" is mostly equivalent to set `/home/`, `/root`, and `/run/user` in `InaccessiblePaths=`.

`InaccessiblePaths` also hides any mounts that are in subdirectories, so if `dataDir=/home/user/whatever` and `ProtectHome=true`, `dataDir` would not be accessible to this service.

I agrees that `ProtectHome` does not have much of an effect with a temporary root file system. I’m happy to change the comment, but I’d like to keep the line commented out, just to have all the options in the list :)
