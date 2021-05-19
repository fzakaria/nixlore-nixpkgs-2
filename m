From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Wed, 19 May 2021 05:33:09 +0000
Message-ID: <104457.rc634924214@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r634924214
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,517 @@
> [...]
> +    # to allow traversal of directories they create in RootDirectory=.
> +    UMask = "0066";
> +    RootDirectory = "/run/public-inbox-${srv}/root";
> +    RootDirectoryStartOnly = true;
> +    WorkingDirectory = stateDir;
> +    MountAPIVFS = true;
> +    BindReadOnlyPaths = [
> +      builtins.storeDir

Nit: Have you checked out the `systemd.services.*.confinement.*` options? They allow you to sandbox a service to only accessing the store paths it actually depends on, instead of anything in the store.
