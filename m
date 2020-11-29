From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hjson: init at 3.0.2
Date: Sun, 29 Nov 2020 02:45:59 +0000
Message-ID: <105309.r540430399@nixpkgs.nixlore.dev>
In-Reply-To: <105309@nixpkgs.nixlore.dev>
References: <105309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105309#pullrequestreview-540430399
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The outputs into bin/ need patching, in particular:

* Delete hjson.cmd, since that's for Windows
* You'll probably need to `patchShebangs` and maybe `makeWrapper` hjson, but it should run without a `python` on the PATH
