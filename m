From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 19 Oct 2023 20:01:52 +0000
Message-ID: <255023.rc1366047108@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1365505887@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1365505887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1366047108
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
> @@ -0,0 +1,166 @@
> [...]
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        RestrictNamespaces = true;

I don't see how we could do a nixos test against tailscale proper as that would require network access? I guess we could do a test against headscale, an alternative server implementation, but it's not high on my list and I'd prefer not blocking this PR for it.
