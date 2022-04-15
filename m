From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 14:18:26 +0000
Message-ID: <168748.c1100136488@nixpkgs.nixlore.dev>
In-Reply-To: <168748@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#issuecomment-1100136488
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a mention of the changed function interface in release notes for `22.05` instead of making arguments optional[^1]. The premises are as follows:

- Within the current revision all platforms have the `cudaPackages` attribute present (verified with `nix repl`).
- This PR also discards `cudatoolkit` from `propagatedBuildInputs` which can cause breakages in very unexpected places.
- We've already made very big changes to nixpkgs cuda infrastracture in the previous PRs that are guaranteed to cause some inconsistencies in out-of-tree projects

With all that, I assume it's better to

- Keep this derivation (and all other cuda-redist derivations) as simple and clean as possible, so that they can serve as an example. The maybe-cudatoolkit version grows rather dense to my taste
- Break the obsolete interface now with the release, so that everyone who possibly cares gets the signal and updates accordingly. Rather than they would experience indirect delayed damage
  - I would actually go as far follow up with a PR that marks `cudatoolkit` and `cudnn` attributes in `all-packages.nix` with a `lib.warn` as deprecated.
- As mentioned before, CUDA is _kind of niche_...

Of course, this is just my thinking, I definitely want to verify it against more experienced nixpkgs maintainers

[^1]: ...well, I'm still trying to figure out what exactly does ofborg not like about this change
