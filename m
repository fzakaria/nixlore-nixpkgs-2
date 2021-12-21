From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: separateDebugInfo causes impurity (ca-derivations)
Date: Tue, 21 Dec 2021 07:39:09 +0000
Message-ID: <151475.c998542767@nixpkgs.nixlore.dev>
In-Reply-To: <151475@nixpkgs.nixlore.dev>
References: <151475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151475#issuecomment-998542767
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this is where it's actually added: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L233-L237.

I do think that the rewriting of store paths has to do with this, since they're 'input-addressed' before rewriting, and the linking (thus insertion of build-id) happens before rewriting store paths. Thus the linker takes the input-addressed store path that's embedded (and possibly the folder location too?) and uses that to generate the build-id.

Nix then goes on to rewrite the path to be content-addressed, but since the input-addressed path was used as input for the build-id, the 'build path' leaks into the build-id.
