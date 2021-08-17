From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Tue, 17 Aug 2021 16:31:57 +0000
Message-ID: <119702.rc690536013@nixpkgs.nixlore.dev>
In-Reply-To: <119702.rc687039275@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.rc687039275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r690536013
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

You could probably see if it's possible to pass the site packages in an environmental variable?

It would need to be the same place recognized by the plugin manager and writeable though, but the only two cases I see are:

 1. executed by a user *with* a $HOME directory, and
 2. executed by a user *without* a $HOME directory (which, frankly, given the use-case of plover may not be a problem in the first place)
