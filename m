From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Sun, 28 May 2023 04:07:08 +0000
Message-ID: <234498.rc1208302551@nixpkgs.nixlore.dev>
In-Reply-To: <234498.rc1208230266@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev> <234498.rc1208230266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#discussion_r1208302551
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -88,17 +79,8 @@ in
> [...]
> -      };
> -
> -      users.users = optionalAttrs (cfg.user == "ntfy-sh") {
> -        ntfy-sh = {
> -          isSystemUser = true;
> -          group = cfg.group;
> +          # Upstream Requirements
> +          LimitNOFILE = 20500;

I just took it from the docs
They said you might want to increase to 20,000 with 500 for file attachements.
My experience with the file limit is that its a pain to get to, and you dont use more resources increasing the limit if you never actually consume it.
I thought it might prevent a few unpleasant debugging sessions to increase the default, but i dont have a strong opinion at all on this, i dont plant to run it at that scale.
