From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Tue, 18 May 2021 11:50:47 +0000
Message-ID: <123466.rc634302437@nixpkgs.nixlore.dev>
In-Reply-To: <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev> <123466.patch.380d73c9c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#discussion_r634302437
X-GitHub-Login: aanderse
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

This line does nothing after your change to the package.
