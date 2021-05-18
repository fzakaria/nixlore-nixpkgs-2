From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Tue, 18 May 2021 08:23:13 +0000
Message-ID: <123046.rc634156387@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc633876946@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc633876946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r634156387
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,251 @@
> [...]
> +    ProtectProc = "invisible";
> +    RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +    RestrictNamespaces = true;
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +    SystemCallArchitectures = "native";
> +    SystemCallFilter = [ "@system-service" "~@privileged @resources @setuid @keyring" ];
> +    TemporaryFileSystem = "/:ro";

No, `TemporaryFileSystem` is a completely new file system, only `Bind*Paths` will be from the "real" file system.
