From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Mon, 02 Oct 2023 17:30:27 +0000
Message-ID: <247037.rc1342967459@nixpkgs.nixlore.dev>
In-Reply-To: <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1342967459
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,95 @@
> [...]
> +        Group = "tang";
> +        DynamicUser = true;
> +        StateDirectory = "tang";
> +        RuntimeDirectory = "tang";
> +        StateDirectoryMode = "700";
> +        UMask = "0077";
> +        CapabilityBoundingSet = [ "" ];
> +        ExecStart = "${cfg.package}/libexec/tangd $STATE_DIRECTORY";

I think the syntax for using an environment variable in `ExecStart` is `${STATE_DIRECTORY}`, not `$STATE_DIRECTORY`, isn't it? Regardless, `%S` always expands to the state directory, so it's probably best to use that.
