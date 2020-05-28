From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: init at 0.17.1
Date: Thu, 28 May 2020 18:10:44 +0000
Message-ID: <89106.rc432027409@nixpkgs.nixlore.dev>
In-Reply-To: <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
References: <89106@nixpkgs.nixlore.dev> <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89106#discussion_r432027409
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,121 @@
> [...]
> +        PrivateDevices = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +        StateDirectory = "matrix-appservice-irc";
> +        StateDirectoryMode = "755";
> +
> +        User = "appservice-matrix-irc";

This seems to be reversed?

```suggestion
        User = "matrix-appservice-irc";
```

Same for group.
