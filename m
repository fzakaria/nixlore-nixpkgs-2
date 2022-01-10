From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: private -> public
Date: Mon, 10 Jan 2022 03:04:36 +0000
Message-ID: <129559.rc780873333@nixpkgs.nixlore.dev>
In-Reply-To: <129559.patch.38e1dbd942d6@nixpkgs.nixlore.dev>
References: <129559@nixpkgs.nixlore.dev> <129559.patch.38e1dbd942d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129559#discussion_r780873333
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -6,7 +6,7 @@ let
>    cfg = config.services.thelounge;
>    dataDir = "/var/lib/thelounge";
>    configJsData = "module.exports = " + builtins.toJSON (
> -    { private = cfg.private; port = cfg.port; } // cfg.extraConfig
> +    { public = cfg.public; port = cfg.port; } // cfg.extraConfig

```suggestion
    { inherit (cfg) public port; } // cfg.extraConfig
```
