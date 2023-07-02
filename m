From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Sun, 02 Jul 2023 15:15:42 +0000
Message-ID: <213867.rc1249568718@nixpkgs.nixlore.dev>
In-Reply-To: <213867.patch.46b3a4935dc3@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev> <213867.patch.46b3a4935dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1249568718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rotp/default.nix b/pkgs/games/rotp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ jdk makeWrapper ];
> +
> +  # By default, the game tries to write to the java class path. If that fails
> +  # (and it always does, since they are in the read-only nix store), it won't
> +  # launch.
> +  patches = [ ./0001-store-config-and-saves-in-XDG_CONFIG_HOME.patch ];

```suggestion
  patches = [
    # By default, the game tries to write to the java class path. If that fails
    # (and it always does, since they are in the read-only nix store), it won't launch.
    ./0001-store-config-and-saves-in-XDG_CONFIG_HOME.patch
  ];
```
Please try to upstream this
