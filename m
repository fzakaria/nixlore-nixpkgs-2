From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Wed, 26 Jan 2022 13:06:31 +0000
Message-ID: <139075.rc792616395@nixpkgs.nixlore.dev>
In-Reply-To: <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r792616395
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -43,11 +43,11 @@ let
> [...]
> -      hashed-mirrors =
> -      connect-timeout = 1
> -    '';
> +    nix.settings = {
> +      substituters = lib.mkForce [];
> +      hashed-mirrors = null;
> +      connect-timeout = 1;
> +    };

There's a bunch of these. Should probably be the default for VM tests. Not a requirement for this PR though.
