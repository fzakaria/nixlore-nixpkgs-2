From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 14 Aug 2022 04:15:00 +0000
Message-ID: <181013.rc945226253@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc945221619@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc945221619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r945226253
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,134 @@
> [...]
> +    systemd.services.peroxide = {
> +      requires = [ "network.target" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

I initially did not, but @SuperSandro2000 requested changing to use `DynamicUser` in their review.  Shall I revert those changes?
