From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sun, 28 Nov 2021 13:39:20 +0000
Message-ID: <147596.c981087391@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-981087391
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KouAkitaki are you using virito-gpu-gl-pci? If so, there is an issue with how waydroid loads the binder_linux module... it should be fixed by #145768 but it hasn't been merged yet. As a workaround, you can disable the `waydroid-container` service and load binder_linux before running `waydroid container start`: `modrobe binder_linux devices=binder,hwbinder,vndbinder`. There is also an issue with the binder_linux module which prevents it from being unloaded without making the system unstable.
