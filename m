From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Wed, 28 Sep 2022 09:10:36 +0000
Message-ID: <193296.c1260615592@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1260615592
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a weird one. Because I did not know about `config.checkMetaRecursively` until now, it is undocumented and used exactly once in the entire nixpkgs. Have you explicitly set that option to true in your configuration?

The pull request I did enabled `config.checkMeta` by default, so it might be the cause nevertheless. Could you please confirm that the commit before works fine?

Also, can you please try to minimize the package set which causes this? I think this is an issue with the check-meta evaluation, and it only surfaces through transitive dependencies.
