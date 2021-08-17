From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Tue, 17 Aug 2021 16:47:53 +0000
Message-ID: <119702.rc690548462@nixpkgs.nixlore.dev>
In-Reply-To: <119702.rc687039275@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.rc687039275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r690548462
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

Upon research you may be interested in the `PYTHONUSERBASE` environmental variable, which I don't believe that `buildPythonPackage` co-opts for its own usage.
