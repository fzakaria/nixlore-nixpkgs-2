From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:47:32 +0000
Message-ID: <243050.rc1261059985@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261059985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +        ProtectProc = "invisible";
> +        # Access write directories
> +        UMask = "0027";
> +        # Capabilities
> +        CapabilityBoundingSet = "";
> +        # Security
> +        NoNewPrivileges = true;
> +        # Sandboxing

```suggestion
        ProcSubset = "all";
        ProtectProc = "invisible";
        UMask = "0027";
        CapabilityBoundingSet = "";
        NoNewPrivileges = true;
```
those comments don't add much and all those settings are sandboxing and security related.
