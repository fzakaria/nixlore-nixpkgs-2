From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Thu, 12 Aug 2021 13:40:15 +0000
Message-ID: <119702.rc687721962@nixpkgs.nixlore.dev>
In-Reply-To: <119702.rc687039275@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.rc687039275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r687721962
X-GitHub-Login: evils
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

the `right solution™` is probably to accept a list of plugins
then the (default) setting of an empty list would not provide the plugin manager

as far as i know this would require packaging all the plugins in nixpkgs
which i'm not willing to do because plover doesn't work on wayland...


for now, setting plover.dev to include the plugin manager does seem like the right way forward

unfortunately i seem to recall the issue with this PR being,
plover not reliably finding the site packages (plugins) installed by the plugin manager
(between a nix-env install, a nix-shell, and a NixOS systemPackages install)
which is something i don't know how to fix, but would like to see fixed before seeing this PR merged
alternatively, we could merge something that works in 1 use-case and let users get annoyed enough to fix it themselves
