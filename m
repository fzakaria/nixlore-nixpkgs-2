From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sun, 10 Nov 2024 11:32:17 +0000
Message-ID: <254369.c2466697740@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2466697740
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand it, yarn only uses either v1 or v2 lockfiles. So would it not be enough pass pass this as an argument and default to v1?

It's not just about lock files, but also the generated deps/cache directories. They need to be bit-reproducible. I'm not sure about the stability guarantees but yarn berry is at [v4 now](https://github.com/yarnpkg/berry/releases). Btw yarn (lock v1) and yarn berry (lock v2) are distinct projects. They should also probably have separate builders/hooks. Personally I would just keep v1 as is and focus only on yarn berry.
