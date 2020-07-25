From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vala doesn't cross-compile
Date: Sat, 25 Jul 2020 22:17:07 +0000
Message-ID: <93248.c663911646@nixpkgs.nixlore.dev>
In-Reply-To: <93248@nixpkgs.nixlore.dev>
References: <93248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93248#issuecomment-663911646
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vala` builds for me cross platform on master (dc1c3f3203b455f1abb62880ca925f1ccd1e9e2c).

For me `pkgsCross.aarch64-multiplatform.vala` still fails on 5717d9d2f7ca0662291910c52f1d7b95b568fec2 (or it did break again). @noneucat did you maybe cross-compile for an architecture that your build host can execute (e.g. `i686` on `x86_64`)?

> I was able to get `dconf` to build by placing `vala` in `buildInputs` (though that's probably not where it's supposed to go).

From a quick lock the dependency seems to to be required only for https://gitlab.gnome.org/GNOME/dconf/-/blob/cc32667c5d7d9ff95e65cc21f59905d8f9218394/client/meson.build#L59. Not sure what we do in this case but to fix cross builds `buildInputs` is then indeed better than `nativeBuildInputs`. Not sure if there's a better solution (other than patching that part). Someday I should have a closer look at https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies and try to understand it.
