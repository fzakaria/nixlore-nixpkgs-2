From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Wed, 14 Jul 2021 01:31:41 +0000
Message-ID: <130062.c879512477@nixpkgs.nixlore.dev>
In-Reply-To: <130062@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#issuecomment-879512477
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also add assertions that the necessary variables are set in the config? Just to provide a friendlier error message.

@happysalada I'm not sure what you mean, assertions on nix variables or shell variables?

For the shell variables, this PR adds `set -u`, so it'll complain e.g. `MYVAR: unbound variable` if an undefined shell variable is accessed.

> Out of curiosity what was your failure case? Did you not set those conf variables or was it something else?

The problem from https://github.com/NixOS/nixpkgs/pull/124055#discussion_r668271575: I didn't put my secrets into the nix store, where they are world-readable. As a result, the `DynamicUser` couldn't read them, but the script continued without giving good error messages.
