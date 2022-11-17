From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.tide: init at 5.5.1
Date: Thu, 17 Nov 2022 22:08:06 +0000
Message-ID: <201646.c1319271150@nixpkgs.nixlore.dev>
In-Reply-To: <201646@nixpkgs.nixlore.dev>
References: <201646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1319271150
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I'm getting a bit further. When playing with the `wrapFish` generated command which by default is:
```
/nix/store/q8f2zk07qi7hmvgppdsfa1pwiihyrnji-fish-3.5.1/bin/fish --init-command "
    set --prepend fish_complete_path '/nix/store/10sigwkk4nlsm2vxyb2aybsrsg0z9dfd-fishplugin-tide-5.5.1/share/fish/vendor_completions.d'
    set --prepend fish_function_path '/nix/store/10sigwkk4nlsm2vxyb2aybsrsg0z9dfd-fishplugin-tide-5.5.1/share/fish/vendor_functions.d'
    set --local fish_conf_source_path '/nix/store/10sigwkk4nlsm2vxyb2aybsrsg0z9dfd-fishplugin-tide-5.5.1/share/fish/vendor_conf.d'
    for c in \$fish_conf_source_path/*; source \$c; end
  "
```

but switching the `--prepend` with `--append` the first error disappears. I'm not sure why
