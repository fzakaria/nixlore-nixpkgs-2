From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sun, 16 May 2021 16:37:57 +0000
Message-ID: <123258.rc633111144@nixpkgs.nixlore.dev>
In-Reply-To: <123258.patch.7a10478ea7b9@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev> <123258.patch.7a10478ea7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#discussion_r633111144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -21,15 +21,41 @@ let
> [...]
> -      ProtectSystem = "full";
> -      PrivateTmp = true;
> -
> -      WorkingDirectory = "/tmp";
> +    Type = "oneshot";
> +    User = "acme";
> +    Group = mkDefault "acme";
> +    UMask = 0022;

```
✗ UMask=                                                      Files created by service are world-readable by default                                                   0.1
```

I'm not sure, but can't we default to `0027` (640, 750) instead?
