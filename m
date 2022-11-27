From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to upgrade due to click-8.1.3 not supported for interpreter python 2.7
Date: Sun, 27 Nov 2022 15:00:17 +0000
Message-ID: <203198.c1328264299@nixpkgs.nixlore.dev>
In-Reply-To: <203198@nixpkgs.nixlore.dev>
References: <203198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203198#issuecomment-1328264299
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah `why-depends` was what I was looking for! It seems like there is a classical equivalent for that command, I just didn't know it existed. (Actually I just grepped through the result of `nix-store -q --tree /run/current-system`, but I wouldn't have found that if I didn't know to Google "why-depends").

The turns out offending package was `pythonPackages.compiledb`, which depends on `click`. I forgot that `pythonPackages` defaults to Python 2... I fixed it just by changing the package to `python3Packages.compiledb`.

Closing this issue now.
