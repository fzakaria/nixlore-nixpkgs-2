From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Sun, 03 Apr 2022 15:08:29 +0000
Message-ID: <162385.r929681930@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#pullrequestreview-929681930
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall this looks good. Can you
* justify the addition of pycaml and the removal of metrics-mirage? (or move them to their own PR)
* remove the change of the default value of buildDunePackage? This is a breaking change to a documented API, and given the feature freeze, it should probably wait for branch off.
* this breaks ocamlPackages_4_09.ocaml-lsp (cppo is missing from PATH)

usync fails to build because of a failure to fetch the source of a dependency, and tlaps fails because of an unrelated dependency.
