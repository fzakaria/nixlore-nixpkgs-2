From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Thu, 16 Sep 2021 09:26:16 +0000
Message-ID: <136429.c920738297@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-920738297
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I think this PR broke help tags for vim plugins. From my investigation, it seems that the [`move-docs`](https://github.com/NixOS/nixpkgs/blob/bbd6421b0391f8822c68d51a39267bb7ab8ee2c0/pkgs/build-support/setup-hooks/move-docs.sh) setup hook is called, and moves the `$out/doc` folder into `$out/share/doc`, and messes up the `vim-gen-doc` hook.

Another (really minor) break from my config, is that now every vim plugin now needs to have the `pname` attribute, which wasn't my case, since I used `writeTextDir` to generate a plugin on the fly.

Thanks for the work as always!
