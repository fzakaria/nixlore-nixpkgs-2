From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit: Fails to build since deterministically built gcc PR merge
Date: Thu, 20 May 2021 09:09:32 +0000
Message-ID: <123685.c844892412@nixpkgs.nixlore.dev>
In-Reply-To: <123685@nixpkgs.nixlore.dev>
References: <123685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123685#issuecomment-844892412
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute `gccStdenv.cc` no longer contains a gcc-based compiler on Darwin, but the clang wrapper.

The breaking change is deleting this one line here: https://github.com/NixOS/nixpkgs/commit/48c952c039b224ea4bde5afa6c9a9b88fa46e550#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L10285

Reverting that one line makes gambit build again.

@baloo  I don't understand what deleting that `cc = gcc;` line is about.  It seems wrong, but I'm not sure reverting is now right.  Thoughts?
