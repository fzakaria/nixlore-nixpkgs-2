From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Tue, 12 Sep 2023 15:15:06 +0000
Message-ID: <254772.c1715921870@nixpkgs.nixlore.dev>
In-Reply-To: <254772@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#issuecomment-1715921870
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things to note:
- Since the plugins are all contained within the bumblebee-status repo, the `withPlugins` override doesn't actually install plugins but rather their `propagatedBuildInputs` (i.e., kind of, runtime dependencies);
- Not all plugins have their dependencies packaged with Nix so I've implemented some logic for marking when a dependency is missing; however, I haven't figured out how to actually print warnings.
