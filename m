From: "teehemkay" <teehemkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapFish: add fish shell wrapper package
Date: Sun, 14 Feb 2021 18:27:35 +0000
Message-ID: <108491.rc575845976@nixpkgs.nixlore.dev>
In-Reply-To: <108491.patch.ae5c6621825f@nixpkgs.nixlore.dev>
References: <108491@nixpkgs.nixlore.dev> <108491.patch.ae5c6621825f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108491#discussion_r575845976
X-GitHub-Login: teehemkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -0,0 +1,25 @@
> [...]
> +  confPath = confDirs ++ map (vendorDir "conf") pluginPkgs;
> +  safeConfPath = map escapeShellArg confPath;
> +
> +in writeShellScriptBin "fish" ''
> +  ${fish}/bin/fish --init-command "
> +    set --prepend fish_complete_path ${escapeShellArgs complPath}
> +    set --prepend fish_function_path ${escapeShellArgs funcPath}
> +    for c in {${concatStringsSep "," safeConfPath}}/*; source $c; end

@pacien  I've just discovered an issue with this line.
When `safeConfPath` only contains a single element, due to some peculiarity w/ brace expansion in fish [1], the expansion will produce a single value of just that single element wrapped into braces, which in turn will result in a silent failure since that path will not actually exist in the file system.

e.g. if safeConfPath just contains `foo`, that line produce something like `for c in '{foo}/*'; source $c; end` which will silently fail, and the corresponding scripts won't be sourced.

Not sure how to fix this. May add a dummy path in the brace force proper expansion?

[1] http://fishshell.com/docs/current/index.html#expand-brace # see examples in the second code block
