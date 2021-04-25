From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Sun, 25 Apr 2021 15:58:23 +0000
Message-ID: <108170.c826347027@nixpkgs.nixlore.dev>
In-Reply-To: <108170@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#issuecomment-826347027
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting `attribute 'coreutils' missing` when I just apply this patch and try to cross-compile `openssl_1_1`. Presumably this is because openssl is part of the bootstrapping process, and at the point where it's supposed to work, `buildPackages.coreutils` doesn't exist yet?

We could do something like
`if buildPackages ? coreutils then buildPackages.coreutils else coreutils`
but maybe that's too kludgy. It did fix the issue for me.
