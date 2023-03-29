From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshoptimizer: init at unstable-2023-03-22
Date: Wed, 29 Mar 2023 08:42:16 +0000
Message-ID: <223572.r1362524341@nixpkgs.nixlore.dev>
In-Reply-To: <223572@nixpkgs.nixlore.dev>
References: <223572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223572#pullrequestreview-1362524341
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You are overwriting a few phases. In general it is best not to overwrite them directly because the internal default one are running hooks like `preConfigure` and `postConfigure`. That makes it easy to extend from outside. Let me see If I can get this to build without phase declarations.

After all these changes your PR should consist of 3 Commits, one for the init of `meshoptimizer` one for the init of `gltfpack` and your maintainership commit.

What you could also do is to combine the two new packages and have the `gltfpack` binary be installed in the `bin` output of the `meshoptimizer` package and its developmentfiles can be installed in the `dev` output. Most of that should be handled automatically if you just declare òutputs = ["bin" "dev"];` , but that is up to you.
