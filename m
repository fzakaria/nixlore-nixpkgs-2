From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 16 Mar 2024 03:27:14 +0000
Message-ID: <178717.c2001417689@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-2001417689
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `writeReferenceClosureToFile` sorts by hashes and guarantees deterministic outputs but is very sensitive to perturbations.

This reminds me that we could sort the paths before passing to `exportReferencesGraph` to avoid unnecessary rebuilds caused by perturbation changes.

Aside from that, I also filter out `null` and empty string before passing to `exportReferencesGraph` to make `writeReferenceClosureToFile` more resilient. `null` is often passed into the `override` interface (`callPackage` or `<pkg>.override`) to "cancel out" package injection, which would cause current (on-`master`) implementation of `writeReferencesToFile` and `writeDirectReferencesToFile` to fail. This use case is properly handled in the proposed `writeReferenceClosureToFile` implementation.
