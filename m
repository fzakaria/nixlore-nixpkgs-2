From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 17:39:33 +0000
Message-ID: <91674.rc553480291@nixpkgs.nixlore.dev>
In-Reply-To: <91674.rc553339247@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.rc553339247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553480291
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix b/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix
> @@ -0,0 +1,114 @@
> [...]
> +    ln -s ${mruby-errno} mruby/build/mrbgems/mruby-errno
> +    ln -s ${mruby-file-stat} mruby/build/mrbgems/mruby-file-stat
> +    ln -s ${mruby-process} mruby/build/mrbgems/mruby-process
> +    ln -s ${mruby-pack} mruby/build/mrbgems/mruby-pack
> +  '';
> +
> +  # Necessary so mruby uses `gcc` instead of `ld` for linking.
> +  # https://github.com/mruby/mruby/blob/e5b61d34f65cabfbe88f3f1709a1f9cff86585de/tasks/toolchains/gcc.rake#L25

That would require patching mruby. There's nothing in mruby-zest that can be patched to workaround this.
