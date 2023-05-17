From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: add package option
Date: Wed, 17 May 2023 13:13:23 +0000
Message-ID: <232339.rc1196499714@nixpkgs.nixlore.dev>
In-Reply-To: <232339.patch.a0b7802372dc@nixpkgs.nixlore.dev>
References: <232339@nixpkgs.nixlore.dev> <232339.patch.a0b7802372dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232339#discussion_r1196499714
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -93,11 +95,11 @@ in
>        serviceConfig = {
>          User = "thelounge";
>          StateDirectory = baseNameOf dataDir;
> -        ExecStart = "${pkgs.thelounge}/bin/thelounge start";
> +        ExecStart = "${cfg.package}/bin/thelounge start";

```suggestion
        ExecStart = "${getExe cfg.package} start";
```
