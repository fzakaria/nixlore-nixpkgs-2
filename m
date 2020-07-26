From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Sun, 26 Jul 2020 09:24:44 +0000
Message-ID: <93784.c663964304@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-663964304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we typically do `makeFlags = [ "sysconfdir=/etc" ]; installFlags = [ "sysconfdir=${placeholder "out"}/etc" ];` so that correct path is compiled in but `make install` still works. Then people can look into `${package}/etc` for inspiration, or just symlink it using `environment.etc` NixOS module.

I guess it would require manual creation of a symlink in `/etc` outside of NixOS but it is probably still preferable to not being able to configure things without rebuilding the derivation. And maybe nix-darwin can automate that.
