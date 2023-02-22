From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Wed, 22 Feb 2023 19:22:16 +0000
Message-ID: <208605.rc1114852766@nixpkgs.nixlore.dev>
In-Reply-To: <208605.rc1114841617@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev> <208605.rc1114841617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1114852766
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -569,7 +569,10 @@ in
>          Restart = "always";
>          # Runtime directory and mode
>          RuntimeDirectory = "gitea";
> -        RuntimeDirectoryMode = "0755";
> +        RuntimeDirectoryMode = "0750";

There are no options in the `gitea` service to work with nginx, so for there is only a manual variant:
```
  users.users.nginx = {
    extraGroups = [ "gitea" ];
  };
```
Someday I'll have to do that. If I don't forget.
