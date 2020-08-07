From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shouldn't environment.homeBinInPath put ~/bin at the end of $PATH instead?
Date: Fri, 07 Aug 2020 06:24:57 +0000
Message-ID: <93723.c670349865@nixpkgs.nixlore.dev>
In-Reply-To: <93723@nixpkgs.nixlore.dev>
References: <93723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93723#issuecomment-670349865
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I too would appreciate protection against such an attack, I don't think moving `~/bin` to the end of `PATH` is enough:  any program with write access to `~/bin` presumably also has write access to, e.g., `~/.bashrc`, so it could put `~/bin` at the start of `PATH` in `~/.bashrc` (and other shells' equivalents) and then install in `~/bin` a malicious `ls` that undoes the edit to `PATH` before deleting itself.

Moving `~/bin` to the end of `PATH` *could* help prevent people from *accidentally* breaking things by writing a script that happens to have the same name as a system program, although this is maybe less of a problem in NixOS because (as I understand it) NixOS-packaged programs generally should call other programs by the latter's store paths rather than by `PATH`.

If I *want* to override some system package's program, I find it easy enough to do so in my NixOS configuration.  I expect some people would insist on not being forced to take the time to `nixos-rebuild` to do so, but then one can always change `PATH` in one's shell rc script.
