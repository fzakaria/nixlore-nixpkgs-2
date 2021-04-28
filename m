From: "evanrelf" <evanrelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Wed, 28 Apr 2021 06:47:30 +0000
Message-ID: <120940.rc621862586@nixpkgs.nixlore.dev>
In-Reply-To: <120940.rc621850636@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.rc621850636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r621862586
X-GitHub-Login: evanrelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +      description = ''
> +      Branch to track
> +
> +      You can also specify a revision or tag, too, if you want to pin this
> +      machine to a specific commit.
> +      '';
> +    };

@lambdadog I'm familiar with this issue because I ran into it when writing `manual-deploy`.

If you tweak the options to more closely match what I have with `manual-deploy`'s CLI options, where the user explicitly says whether they're specifying a rev or a ref, then you can handle both cases.

You can't `fetch` a specific rev, so you'd just `fetch` everything from the remote, and then `checkout` that rev.
