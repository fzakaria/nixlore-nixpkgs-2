From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Mon, 30 Oct 2023 11:18:56 +0000
Message-ID: <222907.c1784976679@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1784976679
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests also use the plugin.*.config key to inject viml code from a plugin into the generated init.vim file. Is it in scope for this PR to also add support for a plugin.*.luaConfig key to the arguments of makeNeovimConfig?

No. I am not decided with `plugin.*.config` support in nixpkgs, I dont want to commit to more complexity just before the release. We can see if the complexity/benefit is worth the trade off after release.
 
> The problem here is that makeNeovimConfig uses vimUtils.vimrcContent which is obviously not lua-config aware.

yeah I think we can steer away from vimUtils.vimrcContent but after the release since that would be a breaking change (it would mean we dont support plug/pathogen installs anymore).

> This leads me to a more general observation: it seems that all the helper functions and wrappers around neovim use different argument names for similar or the same thing and this seems to be partly because they try to be similar to the vim helper functions. Is it a good idea to try to structure this all a bit better or is it just not worth the work?

I tried to remove some complexity from vim+nixpkgs code (removing support for pathogen/vam etc) while introducing new features and keeping backwards complexity. As a result the nix code to configure neovim is really complex. With structured attributes we have a solution that allows for elegant and simple configurations so I agree with your suggestion that we can improve agument names. But once again we can't do that right before a release so I think what is possible here for 23.11 is to default to init.lua while keeping all the current generation as is (i.e., viml) and just tweak the test to find the viml script referenced by the generated init.lua and compare it against a golden/hardcoded value as is the case.
