From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xprompt: init at 2.5.0
Date: Wed, 06 Jul 2022 00:28:02 +0000
Message-ID: <180271.rc914302601@nixpkgs.nixlore.dev>
In-Reply-To: <180271.patch.234be397d653@nixpkgs.nixlore.dev>
References: <180271@nixpkgs.nixlore.dev> <180271.patch.234be397d653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180271#discussion_r914302601
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xprompt/default.nix b/pkgs/tools/X11/xprompt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  postPatch =
> +    let
> +      configFile =
> +        if lib.isDerivation conf || builtins.isPath conf
> +        then conf else writeText "config.h" conf;
> +    in
> +    lib.optionalString (conf != null) "mv ${configFile} config.h";

Do you want to actually move the file that was created in the store? `ln` / `cp` seems more appropriate to me.
