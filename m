From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Thu, 20 Jul 2023 14:46:42 +0000
Message-ID: <237978.c1644060953@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1644060953
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `WAYLAND_DEBUG=1` I've noticed the following line just before the crash:

> [ 538494.774] wl_display@1.error(wl_surface@50, 2, "Buffer size (204x59) must be an integer multiple of the buffer_scale (2).")

This gets triggered by trying to drag a editor tab, presumably because the draggable preview uses an invalid dimension.
