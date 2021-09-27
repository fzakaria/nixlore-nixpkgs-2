From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Mon, 27 Sep 2021 20:39:13 +0000
Message-ID: <139354.c928256962@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-928256962
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:

1. @samueldr helpfully pointed out that the symlink in /etc might be preferable since all applications have a more consistent view, rather than relying on the exact env vars of their calling env.
2. It seems like it might make sense to link the entire /etc search dir to the /run/ path, but then this doesn't feel nvidia-specific anymore. (But maybe it doesn't matter, other modules could specify the same symlink and it'd be fine).
3. There IS an env var to override the search paths: https://github.com/NVIDIA/egl-wayland/issues/39#issuecomment-927288015 but again, I'm not sure we should try to use it now. Seems like maybe more of a development feature.
