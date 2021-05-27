From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Thu, 27 May 2021 09:22:58 +0000
Message-ID: <120445.c849480887@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-849480887
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the home-manager breaking change was expected (hence my HM PR), but I was waiting for this PR to reach nixos-unstable before updating HM.

> Not sure if this will be a problem, but home-manager used to put extraConfig before any of the additional plugin configuration whereas this change puts customRC after.

I am surprised by that (maybe because I am running forks for a long time so didn't notice). Having customRc after plugin declaration is more sensible, there is a `beforePlugin` setting in the vimUtils config generator that can be used for that end (via `configure` I think, maybe setting this would be overriden by HM). 

Anyway, I plan some additionnal changes to neovim to support lua so my next step is to add some more testing in nixpkgs to avoid the recent breakage we had regarding neovim utilkities in nixpkgs (all my fault, but it also brought new features so it was not for free).
