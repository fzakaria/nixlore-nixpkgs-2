From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Fri, 06 Oct 2023 14:01:11 +0000
Message-ID: <258558.rc1348762486@nixpkgs.nixlore.dev>
In-Reply-To: <258558.r1661900718@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.r1661900718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1348762486
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,214 @@
> [...]
> +        AmbientCapabilities = "";
> +        CapabilityBoundingSet = "";
> +        DynamicUser = true;
> +        IPAccounting = true;
> +        IPAddressAllow = cfg.bindIP;
> +        IPAddressDeny = "any";
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;

I understand security motivations for these settings, but is this service really that sensitive? Does it process the uploaded files in a meaningful way that could lead to RCE?
