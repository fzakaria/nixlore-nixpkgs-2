From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover: add dev-with-plugins
Date: Thu, 28 Jan 2021 17:41:39 +0000
Message-ID: <110658.rc566284277@nixpkgs.nixlore.dev>
In-Reply-To: <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
References: <110658@nixpkgs.nixlore.dev> <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110658#discussion_r566284277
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

Couple of thoughts:

~~Recommend adding a `withPluginManager` passthrough to the `dev` attribute and having this point to it. This allows one to override `plover.dev` if they desire and still have access to `withPluginManager` behavior without having to create an overlay (through `(plover.dev.overrideAttrs (old: ...)).withPluginManager`)~~

Also I think it's probably confusing to have a `withPackages`-sounding attribute in the packageset be an attribute that doesn't take an argument (namely, a list of the plugins). I notice that you used kebab-case to name it, which disambiguates it a little from functions like `emacsWithPackages` but personally I'd like to see 1 of 3 things:
  - Making it crystal clear exactly what this is -- ie. calling it something like `dev-with-plugin-manager`
  - Just adding `plugin-manager` to `dev` (making it disableable with an override, perhaps)
    - Honestly I think this is the behavior most people would be expecting by default anyway, since on every other platform I can think of, when you install plover dev, the plugin manager comes with.
  - Implementing `emacsWithPackages`-like functionality
