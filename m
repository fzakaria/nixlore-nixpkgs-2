From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: more info for darwin.linux-builder
Date: Tue, 08 Aug 2023 22:24:52 +0000
Message-ID: <245004.rc1287751362@nixpkgs.nixlore.dev>
In-Reply-To: <245004.rc1287654359@nixpkgs.nixlore.dev>
References: <245004@nixpkgs.nixlore.dev> <245004.rc1287654359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245004#discussion_r1287751362
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -45,10 +46,39 @@ nixos login: builder (automatic login)
>  
>  > Note: When you need to stop the VM, run `shutdown now` as the `builder` user.
>  
> +Because the builder is not running by default on port 22, you will also need to create a new file at `/etc/ssh/ssh_config.d/100-linux-builder.conf`:
> +
> +```
> +Host linux-builder

I added a module in `nix-darwin` for the macOS builder which also generates the file so it may not be necessary as the docs currently use `nix-darwin` to create the launchd daemons.

https://github.com/LnL7/nix-darwin/blob/master/modules/nix/linux-builder.nix
