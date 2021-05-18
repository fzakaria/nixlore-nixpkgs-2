From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Tue, 18 May 2021 12:29:53 +0000
Message-ID: <123466.rc634329701@nixpkgs.nixlore.dev>
In-Reply-To: <123466.rc634302437@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.rc634302437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r634329701
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -1,17 +1,50 @@
> [...]
> -  '';
> +  config = mkMerge [
> +    {
> +      environment.systemPackages = [ pkgs.mdadm ];
> +
> +      services.udev.packages = [ pkgs.mdadm ];
> +
> +      systemd.packages = [ pkgs.mdadm ];

Interesting. I thought I just undid the change that introduced the systemd units and didn't check back on whether that change was related to changes in swraid.nix at that time. I'll double-check this.
