From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Tue, 22 Feb 2022 17:53:55 +0000
Message-ID: <161344.r890157067@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#pullrequestreview-890157067
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. How did you test it?

It would be nice to add `strictDeps = true` on every derivation which you fix. This allows to test if the partition between buildInputs and nativeBuildInputs is correct without cross compiling. This is the one true way to know if ppx libs belong to buildInputs or to nativeBuildInputs. In case strictDeps do not work at all in problematic cases (everything involving gtk3 is problematic for example), you can leave it to false, of course. But such a PR would bitrot very fast if we cannot set strictDeps to true on a large proportion of them.
