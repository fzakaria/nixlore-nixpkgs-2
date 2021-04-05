From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 05 Apr 2021 09:10:54 +0000
Message-ID: <113244.rc606996576@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606996576
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
> @@ -0,0 +1,150 @@
> [...]
> +  };
> +
> +  config = with scfg; lib.mkIf (cfg.enable && elem "todo" cfg.services) {
> +    users = {
> +      users = {
> +        "${user}" = {
> +          group = user;
> +          description = "meta.sr.ht user";

```suggestion
          extraGroups = [ "postfix" ];
          description = "todo.sr.ht user";
```
