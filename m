From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Add enable option
Date: Wed, 06 Oct 2021 20:34:26 +0000
Message-ID: <120565.rc723655459@nixpkgs.nixlore.dev>
In-Reply-To: <120565.patch.cc3f2432d0d0@nixpkgs.nixlore.dev>
References: <120565@nixpkgs.nixlore.dev> <120565.patch.cc3f2432d0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120565#discussion_r723655459
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -82,6 +82,12 @@ in
>  
>      nix = {
>  
> +      enable = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = "Whether to enable the Nix daemon.";

This isn't just about the daemon. The root user doesn't get a nix either.

I think we can safely say something like

```suggestion
        description = "Whether to enable Nix. Disabling Nix makes the system hard to modify and the Nix programs and configuration will not be made available by NixOS itself.";
```
