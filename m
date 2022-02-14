From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: During nixos-rebuild switch --upgrade: proc-sys-fs-binfmt_misc.mount is not active, cannot reload
Date: Mon, 14 Feb 2022 14:27:52 +0000
Message-ID: <155485.c1039150505@nixpkgs.nixlore.dev>
In-Reply-To: <155485@nixpkgs.nixlore.dev>
References: <155485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155485#issuecomment-1039150505
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about this: We restart automount units instead of stopping and starting them? Then, when reloading a mount unit we check whether this is triggered by an automount unit and if so we check whether the automount got restarted?
