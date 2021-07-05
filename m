From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gc: remove unnecessary text derivation
Date: Mon, 05 Jul 2021 14:50:39 +0000
Message-ID: <128950.c874169746@nixpkgs.nixlore.dev>
In-Reply-To: <128950@nixpkgs.nixlore.dev>
References: <128950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128950#issuecomment-874169746
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the ability to script the amount collected, which is used in the hercules-ci-agent flake `*-profile` modules and also independently used across at least two organizations that I know of.
One derivation less would be nice, but I it's not worth the breakage and loss of functionality.

The root of the problem is that nix gc options aren't flexible enough. If we had an option to specify the amount of _free space_ to _ensure_, that would make this PR possible without breaking all those configurations.
