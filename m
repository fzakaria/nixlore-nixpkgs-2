From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/asf: fix home directory permissions, for real
Date: Fri, 03 Jun 2022 16:53:06 +0000
Message-ID: <176133.rc889155682@nixpkgs.nixlore.dev>
In-Reply-To: <176133.rc889133219@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev> <176133.rc889133219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133#discussion_r889155682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -158,6 +158,7 @@ in
>  
>      users = {
>        users.asf = {
> +        createHome = true;

Oh, yeah that makes a lot of sense. I also reverted one commit from yesterday.
Now the config is never world readable and should be fixed by system on the next restart.
