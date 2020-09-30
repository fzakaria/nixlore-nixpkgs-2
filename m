From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Wed, 30 Sep 2020 02:57:35 +0000
Message-ID: <90430.c701127430@nixpkgs.nixlore.dev>
In-Reply-To: <90430@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#issuecomment-701127430
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came back to work on this.

I had to hack around with `makeWrapper` since `arg0` is **NOT** the one set with `exec -a` within the bash scripts.
For instance, calling `byobu-screen` calls `.byobu-screen` and `arg0` within the script is the path to `.byobu-screen`.

Byobu reads the `arg0` to know which backend (between tmux and screen) it should start which is why all packages had to be wrapped with the non-default name.
