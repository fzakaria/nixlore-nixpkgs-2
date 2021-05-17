From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Mon, 17 May 2021 19:08:35 +0000
Message-ID: <123046.rc633794487@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633116132@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633116132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r633794487
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,251 @@
> [...]
> +    RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +    RestrictNamespaces = true;
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +    SystemCallArchitectures = "native";
> +    SystemCallFilter = [ "@system-service" "~@privileged @resources @setuid @keyring" ];
> +    TemporaryFileSystem = "/:ro";
> +    UMask = "026";

No particular reason, I changed it. Thanks!
