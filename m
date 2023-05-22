From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-agda: init at 2022-03-01
Date: Mon, 22 May 2023 10:27:27 +0000
Message-ID: <232992.c1556967917@nixpkgs.nixlore.dev>
In-Reply-To: <232992@nixpkgs.nixlore.dev>
References: <232992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232992#issuecomment-1556967917
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like nvim-treesitter's tests are failing because we were on a commit when a language's queries were [added](https://github.com/nvim-treesitter/nvim-treesitter/commit/8e817bebf9184cab6c59205e1aed3fdce11c8c51) but the bot didn't [catch up](https://github.com/nvim-treesitter/nvim-treesitter/commit/18c393108eb61c2d5157815b9af0e8f5b75c5109) and add it to the lock file yet. This shouldn't be an issue any more once we rerun the udpate script

Alright, I'm pretty sure that's fixed now. Ofborg did fail on `x86_64-darwin`, but I'm pretty sure that's spurious, and it's building the wrong commit. If you look in the [log](https://logs.ofborg.org/?key=nixos/nixpkgs.232992&attempt_id=97efcedd-d582-4c73-8904-df2d885c2ecd), you can see it building `c-grammar-0.0.0+rev=424d014`, which is the version that `c-grammar` has on master, even though this PR has upgraded to `c-grammar-0.0.0+rev=cac392a`. The other ofborg builds, which pass, are building the correct version of `c-grammar`.

I tried rerunning ofborg, but it didn't work. You probably need to be a nixpkgs commiter or something like that ¯\\\_(ツ)_/¯
