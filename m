From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sat, 23 Jul 2022 12:15:07 +0000
Message-ID: <181963.rc928116885@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc927588228@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc927588228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928116885
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    	      leaveDotGit = true;
> +    	    };
> +    	    doCheck = false;
> +    	  });
> +    	EOS
> +      return 1
> +    }
> +    SCRIPT

Oh wait, by "auto updater", do you mean that updating nixpkgs should also update ble.sh automatically?
I thought you're talking about ble-update because you mentioned to `_package.sh`!

Could you explain why you think you should omit this part, with how you think it is related to nix's auto updater?
I don't understand because it seems unrelated. Nix package is highly possible to be behind ble.sh's master branch, and ble-update is just kind enough to tell users how to use the latest master when they want to update it eagerly.

Again, this is already discussed at https://github.com/akinomyoga/ble.sh/discussions/212#discussioncomment-3196490. `_package.sh` is to disable `ble-update` which can break nix store.
