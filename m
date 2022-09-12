From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Mon, 12 Sep 2022 14:08:15 +0000
Message-ID: <188949.rc968468399@nixpkgs.nixlore.dev>
In-Reply-To: <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r968468399
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,227 @@
> [...]
> +      ensureDatabases = [ "listmonk" ];
> +    };
> +
> +    users.users."listmonk" = {
> +      isSystemUser = true;
> +      group = "listmonk";
> +    };
> +    users.groups."listmonk" = { };

DynamicUser on the service (with User= and Group= set as is now) will work for unix auth in postgres even if no static user is configured. if you've only added these for the service process they could go away (but if there's a cli that may of course be a different story)
