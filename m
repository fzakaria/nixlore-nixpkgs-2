From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sun, 16 May 2021 16:40:47 +0000
Message-ID: <123258.rc633111415@nixpkgs.nixlore.dev>
In-Reply-To: <123258.rc633111144@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev> <123258.rc633111144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#discussion_r633111415
X-GitHub-Login: m1cr0man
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

Yeah I've done that in https://github.com/NixOS/nixpkgs/pull/121750/files.
