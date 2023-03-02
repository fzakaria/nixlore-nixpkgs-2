From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Thu, 02 Mar 2023 16:42:28 +0000
Message-ID: <218171.r1322215232@nixpkgs.nixlore.dev>
In-Reply-To: <218171@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#pullrequestreview-1322215232
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm fine with this to be an opt-in feature, but I don't want to have it on by default: gitea is supposed to be a somewhat minimal thing to deploy, so I don't want to have static files in the out path for **several** compression algorithms in the runtime closure.

I'm fine with either an option that's **not** on by default or separate derivation outputs (although I guess Sandro won't like that because it implies an increased build-time by default).

> Add option withStatic?

That one is IMHO pretty misleading since I'd expect a `withStatic` to have something to do with static linking.

I'd suggest something like `withGzippedArtifacts`/`withBrotliArtifacts` (though I'm wondering if there's an even better choice than *Artifacts.

Also, speaking of closure-size: would it be an option to only include the compressed artifacts in the output (of gzip xor brotli) and remove the static files? Most likely not by default, though.
