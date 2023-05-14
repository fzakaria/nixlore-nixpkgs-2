From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trippy: init
Date: Sun, 14 May 2023 09:48:52 +0000
Message-ID: <231707.rc1193112790@nixpkgs.nixlore.dev>
In-Reply-To: <231707.patch.3aa6580f465a@nixpkgs.nixlore.dev>
References: <231707@nixpkgs.nixlore.dev> <231707.patch.3aa6580f465a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231707#discussion_r1193112790
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/trippy.nix b/nixos/modules/programs/trippy.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    security.wrappers.trip = {
> +      owner = "root";
> +      group = "root";
> +      capabilities = "cap_net_raw+p";
> +      source = "${pkgs.trippy}/bin/trip";

```suggestion
      source = lib.getExe pkgs.trippy;
```
