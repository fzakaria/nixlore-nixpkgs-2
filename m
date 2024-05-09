From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 12:24:19 +0000
Message-ID: <243448.c2102563183@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102563183
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not deep enough into nix, but I believe it might not be that hard to create a local cash directory for flutter when nix-installing it?

The issue is that flutter expects the cache directory to be inside the flutter root, they frequently refer to it using relative paths, for example [link](https://github.com/search?q=repo%3Aflutter%2Fflutter+%27..%27&type=code&p=1) and [link](https://github.com/search?q=repo%3Aflutter%2Fflutter+%27bin%27+%27cache%27&type=code). This needs to be fixed upstream, trying to patch this would be like playing whack-a-mole.
