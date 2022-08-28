From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Sun, 28 Aug 2022 13:04:44 +0000
Message-ID: <187026.rc956726027@nixpkgs.nixlore.dev>
In-Reply-To: <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r956726027
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
> @@ -0,0 +1,136 @@
> [...]
> +          RootDirectory = rootDirectory;
> +          BindReadOnlyPaths = [ builtins.storeDir ];
> +          InaccessiblePaths = [ "-+${rootDirectory}" ];
> +          RuntimeDirectory = baseNameOf rootDirectory;
> +          RuntimeDirectoryMode = "700";
> +          AmbientCapabilities = capabilities;
> +          CapabilityBoundingSet = capabilities;
> +          UMask = "0066";

is `0066` needed for something? feels like `0077` would be better.
