From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 17:07:22 +0000
Message-ID: <109393.rc558443735@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc557812493@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc557812493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r558443735
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +        defaultText = "pkgs.bee";
> +        example = "pkgs.bee-unstable";
> +        description = "The package providing the bee binary for the service.";
> +      };
> +
> +      ### NOTE let's call the nix variables the same as bee calls them
> +
> +      config = mkOption {

@aanderse thank you for your work! it looks good to my uninitiated eyes. i've pushed them into this PR.

can you please help me with how i can test this on my nixos install? the manual is either out of date, or i just couldn't figure out how to install this service onto my nixos install.

there's quite some work left to do, because ethereum's clef service needs to be packaged/started with a special setup that is suitable for bee (relaxed permissions due to their automated interactions).

i think it doesn't make sense to package a bee-clef separately from bee, but i asked for clarification whether bee-clef is ever useful without bee also being installed. if not, then i think the service should depend on the go-ethereum package to provide the clef binary, and set up a systemd service with the proper config for bee.

PS: i first installed nixos a couple of weeks ago as my main linux, and i'm loving it! nix and nixos has its quirks, especially in some of the opaque DWIM behavior that is rather hard to follow for a newcomer... and the naming of the entities in the code is very much not helpful. related parts of the codebase should be grep'able to help newcomers grasp it, and it's often not the case.
