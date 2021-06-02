From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 2.0.3 -> 2.2.1
Date: Wed, 02 Jun 2021 12:54:10 +0000
Message-ID: <125365.c853002206@nixpkgs.nixlore.dev>
In-Reply-To: <125365@nixpkgs.nixlore.dev>
References: <125365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-853002206
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -A flutter` isn't going to drop you in the build env of flutter. It's going to build flutter and drop you in a shell with flutter available, as if you would have installed it with `nix-env -iA nixpkgs.flutter`. To enter the build env, you probably would use the breakpointHook cf https://discourse.nixos.org/t/debug-a-failed-derivation-with-breakpointhook-and-cntr/8669.

That said, I wouldn't use it to fix the patch. First I would see what the patch does, then I'd check wether it's needed or not. And if needed, I would copy the sources, patch them manually by looking at the broken patch and remake the new patch.

NB : the path to the sources or the sources' tar file is generally given at the top of the build logs.
