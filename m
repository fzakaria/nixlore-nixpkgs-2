From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.31.0 -> 10.12.0
Date: Thu, 30 Mar 2023 23:25:28 +0000
Message-ID: <222113.c1491090668@nixpkgs.nixlore.dev>
In-Reply-To: <222113@nixpkgs.nixlore.dev>
References: <222113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222113#issuecomment-1491090668
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GabrielDougherty @SuperSandro2000 This broke postman for me -- any thoughts on what's going on?
> 
> Here's what happens on nixos-unstable (current commit at time of testing is [4bb072f](https://github.com/NixOS/nixpkgs/commit/4bb072f0a8b267613c127684e099a70e1f6ff106))
> 
> ```
> caleb@work-vmware> NIXPKGS_ALLOW_UNFREE=1 nix run --impure 'github:nixos/nixpkgs/nixos-unstable#postman'                             
> [113845:0328/144259.027576:FATAL:fork_and_spawn.cc(196)] posix_spawn: No such file or directory (2)
> ```
> 
> Reverting to 9.31.0 works, which I tested by doing `NIXPKGS_ALLOW_UNFREE=1 nix run --impure 'github:nixos/nixpkgs/8ad5e8132c5dcf977e308e7bf5517cc6cc0bf7d8#postman'`. I found the commit from https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=postman ... it's from 3/11.

~~What's your arch?~~ Reproduced by me on `x86-64-linux` - patched and PR created (see below).
