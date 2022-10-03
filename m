From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Mon, 03 Oct 2022 12:16:48 +0000
Message-ID: <192639.c1265355783@nixpkgs.nixlore.dev>
In-Reply-To: <192639@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#issuecomment-1265355783
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews, I addressed the comments.

The most notable change is that the tests are now run before the build (in the `buildPhase`).

I considered keeping the `checkPhase`and modifying the `phases`variable to change the orders of the phase but it is [discouraged](https://nixos.org/manual/nixpkgs/stable/#ssec-controlling-phases) and I suppose it could be a bit surprising, so I chose the simplest way.

This way the `doCheck` variable is not needed anymore, which simplifies the interface a bit.
Now tests just need to be added to `bazelTestTargets`to be run, and this variable is empty by default.
