From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.altair installs, but is not usable
Date: Mon, 07 Aug 2023 00:57:13 +0000
Message-ID: <247274.c1667034914@nixpkgs.nixlore.dev>
In-Reply-To: <247274@nixpkgs.nixlore.dev>
References: <247274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247274#issuecomment-1667034914
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really due to reticulate and how to deal with that. I've been thinking about this recently (https://github.com/NixOS/nixpkgs/pull/244612) but it's not clear how to ensure python dependencies are available for packages like altair. We can't have multiple versions of reticulate with different package sets available, so we'd need to handle python deps with a fixed point and that requires some significant refactoring.
