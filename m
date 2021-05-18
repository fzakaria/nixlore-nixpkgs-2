From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Tue, 18 May 2021 08:19:02 +0000
Message-ID: <123046.rc634153186@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633875884@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633875884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r634153186
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,251 @@
> [...]
> +    DeviceAllow = "";
> +    LockPersonality = true;
> +    MemoryDenyWriteExecute = true;
> +    NoNewPrivileges = true;
> +    PrivateDevices = true;
> +    PrivateMounts = true;
> +    # Needs to connect to redis
> +    # PrivateNetwork = true;

The list of options here is (as far is I know) the exhaustive list of options to secure a systemd service. My intention was, that this list can be easily revised or copied to other services without the need to search through all systemd manpages again. That’s why I listed all options and commented on the ones that differ from the most secure setting.
