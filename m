From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: Why is `-lncurses` added to `LIBS` in `python3-config`?
Date: Wed, 16 Mar 2022 21:03:07 +0000
Message-ID: <158256.c1069629916@nixpkgs.nixlore.dev>
In-Reply-To: <158256@nixpkgs.nixlore.dev>
References: <158256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158256#issuecomment-1069629916
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. Starting from your finding, I got to 9d3b0a2cb7451bb09080965ef40fdaef6bc8cab7 (May 2008), which seems to finally be the root commit introducing the linker flag. The commit msg includes "Also readline support for python.", which seems to confirm what you wrote before.

> It's possible that you can just remove it.

I was suspecting that. I'll try to build a few python-based pkgs and see if they work. Sadly I cannot rebuild and test all dependent 38k pkgs... So, if this basic test works, I create a PR for `staging` and let someone else with more knowledge take care of it.
