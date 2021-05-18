From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.ruby-libvirt: fix build with ruby 3.x
Date: Tue, 18 May 2021 16:55:59 +0000
Message-ID: <123445.rc634583447@nixpkgs.nixlore.dev>
In-Reply-To: <123445.rc634175271@nixpkgs.nixlore.dev>
References: <123445@nixpkgs.nixlore.dev> <123445.rc634175271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123445#discussion_r634583447
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -2202,6 +2202,14 @@
>        type = "gem";
>      };
>      version = "0.7.1";
> +    dontBuild = false;
> +    postPatch = ''
> +      # https://gitlab.com/libvirt/libvirt-ruby/-/commit/43543991832c9623c00395092bcfb9e178243ba4

There are commits prior to this commit that don't let it be applied cleanly. Should I cherry-pick it?

Beside this, I need to move these modifications to `pkgs/development/ruby-modules/gem-config/default.nix`
