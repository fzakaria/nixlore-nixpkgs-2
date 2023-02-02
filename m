From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Thu, 02 Feb 2023 16:02:00 +0000
Message-ID: <214193.rc1094736951@nixpkgs.nixlore.dev>
In-Reply-To: <214193.patch.63e3f8da0977@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.patch.63e3f8da0977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1094736951
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/multipass.nix b/nixos/modules/virtualisation/multipass.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [cfg.package];
> +
> +    systemd.services.multipass = {
> +      description = "Multipass orchestrates virtual Ubuntu instances";
> +
> +      wantedBy = ["multi-user.target"];

Spaces around brackets.

```suggestion
      wantedBy = [ "multi-user.target" ];
```
