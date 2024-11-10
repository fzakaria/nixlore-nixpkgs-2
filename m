From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sun, 10 Nov 2024 10:53:24 +0000
Message-ID: <254369.c2466685861@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2466685861
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah ok. So we would implement something along the lines of your example here (https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2080460150) and fix it with a certain `yarn` version, right?

As far as I understand it, yarn only uses either `v1` or `v2` lockfiles. So would it not be enough pass pass this as an argument and default to `v1`?

Also, we could implement an argument passed to the builder for the compression level. This way, if an upstream developer uses a different compression level by default, we could pass that along and default to `0` as it is the standard upstream
