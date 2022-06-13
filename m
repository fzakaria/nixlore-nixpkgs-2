From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Mon, 13 Jun 2022 20:20:25 +0000
Message-ID: <173452.c1154389610@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#issuecomment-1154389610
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PlumpMath
> 
> No problem, my description wasn't very clear. Here's my view:
> 
> Your current error ("Build Error building classpath. Failed to read artifact descriptor for org.clojure:clojure:jar") is caused by the nix sandbox. What happens there is the clojure dependency management library `tools.deps` tries to pull a dependency from maven.org. It fails, because the sandbox bans all network access. In the specific error you're seeing, the dependency it's trying to fetch is `clojure` itself. However, even if you fixed that, all the other clojure and Java dedendencies of `nbb` would fail to get fetched for the same reason.
> 
> There are ways to stop `tools.deps` from pulling dependencies from the network. When using `clj2nix` or `clj-nix`, the way is to prefetch all the dependencies into a `/nix/store` path and then give that classpath to clojure in your derivation whenever you run it. Your PR already does the first part (prefetch) but not the second part. That is, you call `bb release` without anything to tell it about this precomputed classpath. For regular `clojure` or `clj` invocations, the flag you need to pass is `-Scp ${someClasspath}`. I do not know how to do it for `bb`, but the documentation can help you here.
> 
> The issue I linked to (https://clojure.atlassian.net/browse/TDEPS-223) is not directly related to this, but it is the cause of another error that you might run into later due to the way you have written your `deps.edn`. Currently, if you have both a `:git/tag` and `:git/sha` in there, it will always go to the network to fetch the tag. The sandbox will also stop this. You can fix this by removing `:git/tag` and putting in a full-length `:git/sha` instead of an abbreviated one.

clearly i got it. Thanks.
