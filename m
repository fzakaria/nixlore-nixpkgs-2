From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover: add dev-with-plugins
Date: Thu, 28 Jan 2021 20:49:45 +0000
Message-ID: <110658.rc566397719@nixpkgs.nixlore.dev>
In-Reply-To: <110658.rc566284277@nixpkgs.nixlore.dev>
References: <110658@nixpkgs.nixlore.dev> <110658.rc566284277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110658#discussion_r566397719
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -52,4 +69,45 @@
> [...]
> +
> +    # tests try to instantiate a virtualenv and lack permission
> +    doCheck = false;
> +
> +    propagatedBuildInputs = [ pip pkginfo dev pygments readme_renderer requests requests-cache requests-futures setuptools wheel ];
> +  };
> +
> +  dev-with-plugins = dev.overrideAttrs (old: {

I've distilled out my thoughts on this and I'm pretty sure the second option is the right way to do this. Plover coming with the plugin manager is *expected behavior* when installing Plover, so it's reasonable to have it be the default.

Ideally it would be disable-able by overriding the package for those who don't want it, and the third option (`emacsWithPackages`-like functionality) could be implemented later by anyone who felt inclined to do so.
