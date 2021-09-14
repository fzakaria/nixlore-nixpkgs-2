From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Tue, 14 Sep 2021 08:54:47 +0000
Message-ID: <136429.c918951432@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-918951432
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been changes to both lua and vim infra. Could you share what nixpkgs you are using. Also why are you using vim-plug, your config doesnt seem to take advantage of it ? 
I dont think nixpkgs should provide this many options when `packpath` covers 90% of the needs, it should live in a 3rd party project like home-manager. But I dont want this PR to be the reason why we removed support for it so now I would rather fix the issue than revert that. As a quickfix, you could probably switch to the native packages (you are already using opt, replace `configure.plug.plugins` with `configure.packages.plugins.opt`.
https://github.com/rvolosatovs/infrastructure/blob/7f301f9375a1df69ec41cbe7c1ad0c11feff9fbc/nixpkgs/neovim/default.nix#L3
