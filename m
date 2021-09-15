From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Allow overriding fetchFromGitLab protocol.
Date: Wed, 15 Sep 2021 17:40:38 +0000
Message-ID: <138033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138033
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This simple change will be a no-op for all existing usages of `fetchFromGitLab`, but allows the caller to override the protocol from the default `https` back to `http` if required.

Needed for testing scenarios and usage against small non-public GitLab instances where HTTPS termination has not been set up.


###### Things done

I picked the first GitLab-using package that came up in the search, mutated the hash, and rebuilt the src, demonstrating no issues introduced by this change:

```
$ nix build ~/nixpkgs#pleroma.src
error: hash mismatch in fixed-output derivation '/nix/store/0rbf0i40fibs8hjffl3bjj0a8p2jnw53-source.drv':
         specified: sha256-1za/qVk2K3q8AtkfXab0MBAHaQnY5enVtfdu64FFPhg=
            got:    sha256-1zp/qVk2K3q8AtkfXab0MBAHaQnY5enVtfdu64FFPhg=
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138033
base-commit: 9dee705a1c2da86d872e2ffde232c8257301d944
