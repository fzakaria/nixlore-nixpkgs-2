From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Thu, 20 Jul 2023 12:21:49 +0000
Message-ID: <244339.rc1269382833@nixpkgs.nixlore.dev>
In-Reply-To: <244339.rc1268065161@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev> <244339.rc1268065161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#discussion_r1269382833
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/wrapper.nix b/pkgs/applications/emulators/retroarch/wrapper.nix
> @@ -3,16 +3,28 @@
> [...]
> +  settingsPath = runCommand "declarative-retroarch.cfg"
> +    {
> +      value = lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings);
> +      passAsFile = [ "value" ];
> +    }
> +    ''
> +      cp "$valuePath" "$out"
> +    '';

Ok, I guess you're right about read-only config being common. But on the other hand, if we use git as an example, it does not make changes to ~/.config/git/config unless the user asks for it. And it doesn't dump all internal config there either (which can get stale on next nixpkgs update).

I tested with a root owned (and minimal/empty) ~USER/.config/retroarch/retroarch.cfg and RetroArch says `Failed saving config to "/home/USER/.config/retroarch/retroarch.cfg"` (in the UI) but otherwise runs fine. When I change a setting in the UI, it doesn't say anything (it allows changes) but when I restart RetroArch it's clear that the settings weren't persisted.

IOW, home-manager style config is doable. But then the user must be aware that even though the UI gives the impression of allowing changes (there's no warning against it after the startup warning -- which quickly goes away), it doesn't work.

It would be nice if upstream would show a warning about being unable to save the config on each attempted config change, and not just at startup. (Saving the config at startup is silly -- the user didn't make any configuration changes yet.)

Note that, although a home-manager style config is doable, having to block an app from dumping state in $HOME to prevent it from breaking itself on the next nixpkgs update is wrong.
