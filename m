From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.0: VAAPI recording broken
Date: Thu, 03 Jun 2021 22:13:29 +0000
Message-ID: <123446.c854220147@nixpkgs.nixlore.dev>
In-Reply-To: <123446@nixpkgs.nixlore.dev>
References: <123446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123446#issuecomment-854220147
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not be the only bug people will have to deal with on 21.05 unless we backport a more recent mesa (>=21.1). Alternative we could also start to includes [this patch](https://gitlab.freedesktop.org/mesa/mesa/-/commit/960c86d6787437b643825baa230bc0cd7f9f7540) as well.

Without it, this will lead to crashes in wine (incl. steam proton) when [initializing a GL context](https://bugs.winehq.org/show_bug.cgi?id=50859) on some hardware (`GLXBadFBConfig` for reference). While one can set `MESA_GL_VERSION_OVERRIDE=4.5` as a workaround, it is hardly ideal and difficult to diagnose from within steam alone.

@NixOS/backports Would it be possible to backport the mesa update currently in staging-next ([#124095](https://github.com/NixOS/nixpkgs/pull/124095)) once it is merged?
