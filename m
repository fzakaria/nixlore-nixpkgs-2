From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Mon, 11 Mar 2024 13:10:44 +0000
Message-ID: <178717.r1927785300@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#pullrequestreview-1927785300
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The name suggests that it only writes the references, but it writes the whole closure.
While this is a pre-existing problem with `writeReferencesToFile`, we should really use a better name.
(It surely caught me off guard: https://github.com/NixOS/nixpkgs/pull/178717/files#r1519520762)

Suggestion: `writeReferenceClosureToFile`

We could then also start deprecating `writeReferences`, which caused all this, but that doesn't have to be done in this PR.
