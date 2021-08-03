From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage on macOS
Date: Tue, 03 Aug 2021 21:38:42 +0000
Message-ID: <132492.c892183869@nixpkgs.nixlore.dev>
In-Reply-To: <132492@nixpkgs.nixlore.dev>
References: <132492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132492#issuecomment-892183869
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, but it seems that you've switched your `system`s around. You'll want to use the cross-compiled packages inside the image, but use a non-cross `dockerTools`.

*Maybe* `dockerTools` can be improved a bit so you can take it from a cross pkgs, but I'm don't think that really enables something new. Functionality like `runAsRoot` is fundamentally tricky, regardless of how it's wired up, but the basics should work if you switch your `pkgs`s around.
