From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Fri, 21 Aug 2020 18:26:12 +0000
Message-ID: <95854.rc474858326@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc474635600@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc474635600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r474858326
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,189 @@
> [...]
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +        StateDirectory = "matrix-appservice-irc";
> +        StateDirectoryMode = "755";
> +
> +        User = "matrix-appservice-irc";
> +        Group = "matrix-appservice-irc";

Yeah, this traces back to https://github.com/NixOS/nixpkgs/pull/62864/files#diff-3d58fcb2c6cff1e8c41ad15bb852a756R154.

It is indeed for the registration file.
