From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 19 Sep 2021 13:01:25 +0000
Message-ID: <133984.rc711741653@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r711741653
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +138,1212 @@ in
> [...]
> +          ProcSubset = mkForce "all";
> +        };
> +      };
> +      extraConfig = mkIf cfg.postfix.enable {
> +        users.groups.${postfix.group}.members = [ cfg.lists.user ];
> +        services.sourcehut.settings."lists.sr.ht::mail".sock-group = postfix.group;
> +        services.postfix = {
> +          destination = [ "lists.${domain}" ];

We also need this stuff for todo.sr.ht.
