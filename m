From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv does not strip on Linux
Date: Thu, 16 Sep 2021 06:50:19 +0000
Message-ID: <138013.c920625878@nixpkgs.nixlore.dev>
In-Reply-To: <138013@nixpkgs.nixlore.dev>
References: <138013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138013#issuecomment-920625878
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't like the idea of globally adding a flag only to remove it again in a wrapper.  Another idea I had was to do this in the definition of make-derivation.nix — the hardening flags are precedent for doing manipulation of environment variables for setup hooks in there. We could add an isGNU attribute to the possible values of stdenv.cc.bintools, and use that?  I don't much like this idea either, but I like it better than adding the flag globally and then wrapping to remove it.  What do you think?
