From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: add passthru.updateScript
Date: Thu, 30 Mar 2023 16:31:09 +0000
Message-ID: <223436.c1490595407@nixpkgs.nixlore.dev>
In-Reply-To: <223436@nixpkgs.nixlore.dev>
References: <223436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223436#issuecomment-1490595407
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need an update script if `nix-update` works just fine?

Sorry, I don't understand what you mean.  I'll try to explain my rationale, so you can tell what I'm missing: I didn't see any automated package updates in the git history, and if I try to run `nix-shell maintainers/scripts/update.nix --argstr package newsboat` on master, it doesn't work.  I noticed other packages with code like `passthru.updateScript = nix-update { };`, and I assumed that using `nix-update` for an `updateScript` was the new best practice.  I tried it, and it worked.

It's no trouble if I made a mistake somewhere out of ignorance, and this PR is unnecessary.  I just want to extend the automatic package update process (processes?) to as many packages as possible.
