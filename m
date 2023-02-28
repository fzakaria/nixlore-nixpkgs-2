From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nixpkgsUpdater, new helper for nixpkgs maintainers
Date: Tue, 28 Feb 2023 19:50:58 +0000
Message-ID: <218834.c1448775450@nixpkgs.nixlore.dev>
In-Reply-To: <218834@nixpkgs.nixlore.dev>
References: <218834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218834#issuecomment-1448775450
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can do this in Nixpkgs, at least not in its current form.  The main problem is that Nix code in Nixpkgs is owned by Nixpkgs.  It's very important for the Nixpkgs development process to be able to make treewide changes, so we can ensure that all packages follow best practices, and iterate rapidly.  With this proposal, code is just copied into Nixpkgs from upstreams, so any changes made in Nixpkgs would be lost every time the package was updated.

There are also licensing considerations unless the upstream Nix code is made available under exactly the same license as Nixpkgs, including the same copyright notice.

If you want to reduce duplication between Nixpkgs and Nix files in upstream projects, a better approach would be to have the upstream Nix code lean on Nixpkgs as much as possible, overriding the Nixpkgs code where required, and having the upstream maintainers be Nixpkgs package maintainers.
