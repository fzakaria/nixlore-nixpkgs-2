From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Thu, 20 Jul 2023 12:26:57 +0000
Message-ID: <244339.rc1269388558@nixpkgs.nixlore.dev>
In-Reply-To: <244339.rc1268065161@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev> <244339.rc1268065161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#discussion_r1269388558
X-GitHub-Login: thiagokokada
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

> Ok, I guess you're right about read-only config being common. But on the other hand, if we use git as an example, it does not make changes to ~/.config/git/config unless the user asks for it. And it doesn't dump all internal config there either (which can get stale on next nixpkgs update).

```
$ git config --global user.signingKey true
error: could not lock config file /Users/thiagoko/.config/git/config: Permission denied
```

I can understand your point that git is only changing when I am explicitly asking it to change my config, but the fact is that the whole idea of NixOS and Home-Manager modules is that we are going probably breaking some features in the program (like in this case `git config`) to get reproducible environments. That is the whole idea.

> Note that, although a home-manager style config is doable, having to block an app from dumping state in $HOME to prevent it from breaking itself on the next nixpkgs update is wrong.

Sure, I never said that what upstream is doing is reasonable and I would love to see this being fixed.
