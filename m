From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Sun, 22 Nov 2020 13:38:46 +0000
Message-ID: <103501.c731750077@nixpkgs.nixlore.dev>
In-Reply-To: <103501@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#issuecomment-731750077
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of testing, on non-cross we should probably change or unset XDG_DATA_DIRS during checkPhase and installCheckPhase.

We don't do this for `PATH` either, so let's keep it simple.
Another reason not to automagically change it for the check phases is that we want the package author to figure out that the data dependency exists, so that they are aware that `XDG_DATA_DIRS` must be set when the package is used.

UPDATE: ofborg fails for other reason; seems to want to build too much
