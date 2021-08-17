From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Tue, 17 Aug 2021 16:38:40 +0000
Message-ID: <119702.rc690541052@nixpkgs.nixlore.dev>
In-Reply-To: <119702.rc687039275@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.rc687039275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r690541052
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

Of course, you would also need the site packages that nixpkgs' `buildPythonPackage` creates, but I'm sure it's possible to do with a bit of work.

At worst you could probably do some patching of plover and the plugin manager here or there to enable it.
