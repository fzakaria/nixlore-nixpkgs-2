From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gtk-doc` fails to cross-compile for aarch64 on `nixos-unstable`
Date: Mon, 22 Mar 2021 21:44:17 +0000
Message-ID: <117181.c804416123@nixpkgs.nixlore.dev>
In-Reply-To: <117181@nixpkgs.nixlore.dev>
References: <117181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117181#issuecomment-804416123
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the same error on staging.

Doing some digging, looks like they import python here in the meson build: https://gitlab.gnome.org/GNOME/gtk-doc/-/blob/master/meson.build#L10. The build looks like it dies right after it finds the aarch64 python so I assume thats the root cause.

Stepping back, I was able to get glib to cross compile by removing gtk-doc from the build inputs while cross-compiling. Not sure if thats the correct approach, however.
