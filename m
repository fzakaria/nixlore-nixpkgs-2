From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 15 Mar 2024 20:27:21 +0000
Message-ID: <178717.c2000396443@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-2000396443
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, should we also make `writeDirectReferencesToFile` accept a list of paths?

Implementation-wise, it's natural for `writeReferenceClosureToFile` to support a list of paths, as the structural `exportReferencesGraph` itself already accepts path list, and the result don't have to be de-duplicated. However, the *direct references* are provided for each closure paths specifically, which means that we'll have to mix and de-duplicate manually if we would like `writeDirectReferencesToFile` to support a list of paths.

Anyway, this is out of the scope of this PR, and should be done in another one.
