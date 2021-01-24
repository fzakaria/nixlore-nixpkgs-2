From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poly2tri-c: updated github repo source location to another mirror
Date: Sun, 24 Jan 2021 13:14:56 +0000
Message-ID: <109812.c766346388@nixpkgs.nixlore.dev>
In-Reply-To: <109812@nixpkgs.nixlore.dev>
References: <109812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109812#issuecomment-766346388
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @nickfraser The way the sources were swapped here is problematic imo. The new GitHub repo isn't just a mirror, but a new upstream, which could author malicious releases in the future. There seems not to be any trust relationship between the original project and the new repo here.

Given that the project seems to be not under development anymore I'd suggest to

- use either the [Google code archive zip file](https://storage.googleapis.com/google-code-archive-source/v2/code.google.com/poly2tri-c/source-archive.zip), as this is where `meta.homepage` points to. Don't know anything about stability of Google code archives though.
- or to add a comment to the `fetchFromGitHub` invocation, stating that the repo is not trusted for future releases.

I'm aware that we can't provide very strong guarantees about authorship in Nixpkgs. But just changing `src` to an untrusted repo should not just happen.

Also pinging the Nixpkgs maintainer @jtojnar here.
