From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should enable flakes automatically when /etc/nixos/flake.nix is found
Date: Thu, 04 Aug 2022 05:33:32 +0000
Message-ID: <181471.c1204780855@nixpkgs.nixlore.dev>
In-Reply-To: <181471@nixpkgs.nixlore.dev>
References: <181471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181471#issuecomment-1204780855
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I explained myself fine...

The problem is that, if your *current* system doesn't have flakes enabled, you cannot use it to build your *next* system if it requires flakes. You have to go through an _intermediate_ system that is like the *current* one but with flakes, and then from there build the *next* system.

Also the error message is unclear. It tells you to add `--extra-experimental-features nix-command` but when you do it, it tells you that it doesn't know anything about that flag.
