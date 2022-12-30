From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Fri, 30 Dec 2022 00:02:40 +0000
Message-ID: <207893.c1367645099@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1367645099
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's mostly about not behaving *too* differently from other systems that use glibc. approaches like shrinkwrap work perfectly fine (better than this, depending on your metric), but it doesn't allow replacing libraries using LD_LIBRARY_PATH for testing purposes or other reasons. that's probably a rather rare thing to do, but if we can avoid baking such a difference in behavior into the core of nixos it's probably worth doing.

the guix approach probably has namespacing issues. if you use `dlmopen` to create different namespaces those will all use the same `ld.so.cache` the initial executable used, which can conflict with what the runpaths of the libraries being loaded into the namespace link to (thus reintroducing unstable locators!). it also requires a file in the filesystem, which comes with location issues (as discussed there), which comes with possible path traversal attacks and difficulties for downstream derivations that use eg buildEnv or other merging systems. the merging problems could all be fixed, but avoiding the altogether would be quite nice.
