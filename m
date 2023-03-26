From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sun, 26 Mar 2023 15:50:01 +0000
Message-ID: <211603.c1484138148@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1484138148
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my original argument was, that I don't use programs.zsh.enable, because the zshrcs it generates are very slow. I ship my own zshrc, that implements the stuff that would be generated anyway, in a faster way using an external dependency.

There should be a feature to disable this assert, as an "I know what I'm doing" switch.

I use a pretty unsafe assumption (only for flakes, could break) that $NIX_PROFILES won't change on runtime, since I don't use channels.

This allows collecting the FPATH for completions to be done in an activation script, and then hard coded into a zshrc, taking away a pretty heavy (like 50ms in my case) for loop
