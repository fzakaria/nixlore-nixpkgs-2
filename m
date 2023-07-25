From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: big closure size of gdb due to multitarget
Date: Tue, 25 Jul 2023 16:02:33 +0000
Message-ID: <203962.c1650118749@nixpkgs.nixlore.dev>
In-Reply-To: <203962@nixpkgs.nixlore.dev>
References: <203962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203962#issuecomment-1650118749
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually wondering if we should flip the default here (i.e. `gdb` is only built for the host CPU architecture and we re-add a `gdb-multiarch` for all targets). Right now, `nix-shell -p gdb` means downloading ~800MiB of runtime closure which will most likely be unused by the majority of gdb users (each `run-*` executable in gdb's `$out/bin` means ~20MiB and we have 31 of them.

cc @Ericson2314 (who introduced this), @lsix @globin @nbp (maintainers), @trofi @dasJ @alyssais (who recently touched this package), opinions?
