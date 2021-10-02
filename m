From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sat, 02 Oct 2021 17:48:26 +0000
Message-ID: <140270.c932792023@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#issuecomment-932792023
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand why those dependencies are added to `propagatedBuildInputs` (or what `propagatedBuildInputs` even means for compiled applications).

`propagatedBuildInputs` is documented here https://nixos.org/guides/nix-pills/basic-dependencies-and-hooks.html#idm140737319497040.

Basically, both `buildInputs` and `propagatedBuildInputs` are runtime dependencies. The difference is that packages in `buildInputs` are directly related to the package itself, respectively what the package ships. So this is used for libraries against which the software (what the package contains) is linked to, but these are not exposed to the user environment (e.g. through the PATH environment variable).

`propagatedBuildInputs` is used for indirect dependencies. These are not directly related to the package itself, since the software in that package works without them, but they are needed in the environment in which the package is used, which means their paths (like library or bin paths) are exposed to the user environment (over the `PATH` variable for example).

> Furthermore, python2 is way beyond its end of life and we generally want to get rid of it. Are the board configurations depending on it really that important?

Yes, it is important. Else I wouldn't add it ;)

It is required for a script which is used for Intel binary blobs at compile time. These are essential for the hardware initialization and all modern platforms depend on them. I pinged an Intel guy to update it, but that might take a while.

>  If so, please at least hide it behind a feature flag.

I can't relate what you mean. Please explain that further.

> Also this probably breaks cross as git is in buildInputs and not in nativeBuildInputs.

Uh, what?
