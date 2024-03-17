From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 17 Mar 2024 11:51:38 +0000
Message-ID: <178717.c2002427155@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-2002427155
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some candidates to name the new build helper.

[`"Closure"`](https://nixos.org/manual/nix/stable/glossary#gloss-closure) is defined in Nix Manual.

> The closure of a store path is the set of store paths that are directly or indirectly “reachable” from that store path; that is, it’s the closure of the path under the references relation. For a package, the closure of its derivation is equivalent to the build-time dependencies, while the closure of its output path is equivalent to its runtime dependencies. For correct deployment it is necessary to deploy whole closures, since otherwise at runtime files could be missing. The command nix-store --query --requisites prints out closures of store paths.
> 
> As an example, if the [store object](https://nixos.org/manual/nix/stable/glossary#gloss-store-object) at path P contains a [reference](https://nixos.org/manual/nix/stable/glossary#gloss-reference) to a store object at path Q, then Q is in the closure of P. Further, if Q references R then R is also in the closure of P.

"Requisties" from `nix-store --query --requisties` could be a similar choice, but "indirect references" should be ruled out due to ambiguity.

As for the suffix, do we really need to emphasize `ToFile`?

Candidate list:

- `writeReferenceClosure`
    - Inconsistent with `writeDirectReferencesToFile`, and users have to memorize when to use the singular / plural form of the word "reference".
- `writeClosureReferences`
    - Consistent with `writeDirectReferencesToFile`.
    - Is it dealing with closure or references?
- `writeClosure`
    - The shortest among all.
    - I'm not sure if there would be confusion with the NAR dump.
- `writeRequisties`
    - An alternative to `writeClosure`, indicating the similarity in behavior with `nix-store --query --requisties`.
    - Do we want the term "closure" and "requisties" to coexist?
