From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk: input methods stop working for gtk apps after version 3.24.32 under wayland (sway)
Date: Wed, 11 May 2022 01:00:57 +0000
Message-ID: <172406.c1123065502@nixpkgs.nixlore.dev>
In-Reply-To: <172406@nixpkgs.nixlore.dev>
References: <172406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172406#issuecomment-1123065502
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this commit is responsible: https://gitlab.gnome.org/GNOME/gtk/-/commit/b5d0c44a87443bc4aadcb35009ecb5e2674432df

Looking at the [script that was used before](https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.33/build-aux/meson/post-install.py#L45), your solution looks about right. Maybe it would be possible to get the paths from pkg-config but not sure if it will end up looking cleaner.
