From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: automatically md-convert option descriptions
Date: Fri, 05 Aug 2022 15:51:01 +0000
Message-ID: <183491.c1206603975@nixpkgs.nixlore.dev>
In-Reply-To: <183491@nixpkgs.nixlore.dev>
References: <183491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183491#issuecomment-1206603975
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we somehow have to get the modules into a derivation to avoid evaluating the entire options tree for each system build, and that requires them being in the store. there was an attempt to at least reuse a flake store path, but that caused dependent packages to have different hashes depending on how they were built (https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1020530593).
