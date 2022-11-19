From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.tide: init at 5.5.1
Date: Sat, 19 Nov 2022 14:09:51 +0000
Message-ID: <201646.c1320893716@nixpkgs.nixlore.dev>
In-Reply-To: <201646@nixpkgs.nixlore.dev>
References: <201646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien : Ok the issue comes from https://github.com/IlanCosman/tide/blob/main/functions/fish_prompt.fish#L41.

The `fish_prompt` function is run in an `eval` and uses the fish path set a L14. This means that, effectively, when drawing the prompt the variables that are set by `wrapFish` in the init command are erased.

One way to bypass this is to set in your config.fish the variables from the init command. 

When running with `XDG_CONFIG_HOME=/tmp/.config ./result/bin/fish` and with `/tmp/.config/fish/config.fish` set to:

```
set --prepend fish_function_path '/nix/store/j8fjvyy0jrb54xyzk9f18fh3jh43ww02-fishplugin-tide-5.5.1/share/fish/vendor_functions.d'
set --prepend fish_complete_path '/nix/store/j8fjvyy0jrb54xyzk9f18fh3jh43ww02-fishplugin-tide-5.5.1/share/fish/vendor_completions.d'
set --local fish_conf_source_path '/nix/store/j8fjvyy0jrb54xyzk9f18fh3jh43ww02-fishplugin-tide-5.5.1/share/fish/vendor_conf.d' '/nix/store/9kbkzc7wfxqw3aaiwxj570avpl6vmqgj-wrapfish.local.fish/share/fish/vendor_conf.d' '/nix/store/l4vkbli7i6z86qyc6j726a1sx9m7zb9j-wrapfish.aliases.fish/share/fish/vendor_conf.d'
for c in \$fish_conf_source_path/*; source $c; end
```

The plugin works.

As this issue realistically only happens when using `wrapFish` I'm not sure I should patch something during the `installPhase` what do you think?
