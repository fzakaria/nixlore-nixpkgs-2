From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Wed, 11 Aug 2021 17:47:59 +0000
Message-ID: <119702.rc687047605@nixpkgs.nixlore.dev>
In-Reply-To: <119702.rc687039275@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.rc687039275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r687047605
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -24,32 +29,78 @@
> [...]
> +      description = "OpenSteno Plover stenography software plugin manager";
> +      homepage = "https://github.com/benoit-pierre/plover_plugins_manager";
> +      license = licenses.gpl2Plus;
> +      maintainers = with maintainers; [ evils ];
> +    };
> +  };
> +
> +  dev-with-plugins = dev.overrideAttrs (old: {

Actually, thinking further, I'm not exactly happy that the `plugin-manager` derivation is exposed as it is either.

While there is the potential usecase that one would want to override the plugin manager, the way it's currently exposed gives no particularly elegant ability to do so (other than simply repeating your `plover-with-plugins` derivation wholesale). It shouldn't be exposed in the `plover` tree's top level as it currently is. My best image for how it *should* be exposed while giving a way to override it probably looks like putting it under a subtree like `plover.devPlugins.plugin-manager`, then `plover.dev` could expose, perhaps, both a `withPluginManager` and `plugins` override argument. If you wanted to swap out the plugin manager with an overridden version, you would set `withPluginManager` to `false`, then add your overridden version to `plugins`.

I'm more than happy for more brainstorming on the subject, though, I admit this probably isn't the most elegant solution but I think we need to deal with a couple of concerns, including:

 1. the plugin-manager being included being an expected default
 2. allowing users to disable it if they wish
 3. making the `plover` subtree not bloated, and
 4. considering the possibility of extending plover with a `withPlugins`-like functionality in the future, which this is already great groundwork for
