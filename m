From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 08 May 2023 05:28:05 +0000
Message-ID: <222354.c1537775358@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1537775358
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @sephii for taking this over, and sorry for never getting around to it myself! I'm happy for you to rebase over my commits and I checked with @yanalunaterra; it's fine to just drop the test commits entirely and replace them with your own, since you rewrote them almost completely. For the patch commits themselves you can add your own `Co-authored-by` lines or overwrite the commit authors with your own and add `Co-authored-by: Emily <vcs@emily.moe>`; I'm fine with either. The existing coauthorship on the caddy2 patch should be updated to `Co-authored-by: Yana Luna-Terra <yana@yana.moe>` as well. It's probably a good idea to remove the git commit headers from the in-tree patch files entirely, since they don't really have any ownership and might be modified arbitrarily in the future.

> This is not fully reliable. A store entry should be reproducible but it is not 100% guaranteed especially with experimental impure derivations. This would work for ca derivations.

While this is true, it's not really relevant, as this matches (actually refines) the behaviour used by the nginx patch that has been in the nixpkgs tree for years. Currently ETags for caddy and h2o are based solely on the file size which is extremely unreliable and leads to far more false caching for paths in the Nix store than for regular files, so this is basically a strict improvement. Additionally the kinds of reproducibility failures one might expect (though hope to avoid) for Nix derivations - build timestamps, perhaps some nondeterministic ordering - are also the kinds that are relatively unimportant to invalidate a cache over. Any derivation that produces meaningfully semantically different outputs with the same hash is, I think, hopelessly broken, and anyone serving its output directly out of the Nix store will be running into problems already.

> I discussed this very briefly over the past two days on the internal Caddy Slack :) Happy to share, that a fix for this can likely get upstreamed in https://github.com/caddyserver/caddy/ instead.

Unfortunately I don't see how this is possible, unless Caddy want to maintain unportable Nix-specific special cases upstream. The patch fundamentally relies on the knowledge that files underneath `/nix/store` are generated in special ways and that their path is a reasonable proxy for their content.
