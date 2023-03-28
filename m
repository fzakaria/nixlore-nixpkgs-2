From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Tue, 28 Mar 2023 11:28:46 +0000
Message-ID: <223390.c1486692960@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1486692960
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from what I understand, nixpkgs tests run in a sandbox, and that won't be available

That's correct.

> instead manually hardcode a mapping stack version -> hpack version, which must have an entry for the stack version that's currently in nixpkgs, i.e. when a new stack version comes in, whoever is doing updates will be forced to update the mapping (not sure where to do this either)

I like what you currently have in your commit, but you'll have to pin the upstream (non-nixpkgs) stack version with a commit hash (and ideally fetch it with something like `fetchFromGitHub` or `fetchurl` or something).  Ideally you'd be able to write it so that when the stack version is bumped in Nixpkgs, the test will automatically start failing.  Also, could you add yourself as a maintainer to the test, so that you'll be pinged when it starts failing?  That would help with the maintenance of the test.

> I couldn't find how to make stack build with a specific version of hpack - could you give me a pointer to where I could see an example/read up on this?

A lot of these types of overrides are in `pkgs/development/haskell-modules/configuration-common.nix`.  Here's an example of overriding the version of a direct dependency for a package:

https://github.com/NixOS/nixpkgs/blob/98f3b08f58ff125ef02d55cd52a83f44f245f2ea/pkgs/development/haskell-modules/configuration-common.nix#L655

You'll likely have to do something similar for hpack with stack.
