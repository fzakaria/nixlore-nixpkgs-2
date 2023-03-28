From: "googleson78" <googleson78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Tue, 28 Mar 2023 09:14:02 +0000
Message-ID: <223390.c1486497701@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1486497701
X-GitHub-Login: googleson78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created [a small patch](https://github.com/googleson78/nixpkgs/commit/37b649218cabc08fc1a5e635d113ef067d0009c4) to adding a test. However, that requires an internet connection, and from what I understand, nixpkgs tests run in a sandbox, and that won't be available(?)

Should I:
* somehow allow connection to the stack official bindist urls in CI (not sure how to do this)
* instead manually hardcode a mapping `stack version -> hpack version`, which must have an entry for the stack version that's currently in nixpkgs, i.e. when a new stack version comes in, whoever is doing updates will be forced to update the mapping (not sure where to do this either)

Additionally, I couldn't find how to make `stack` build with a specific version of `hpack` - could you give me a pointer to where I could see an example/read up on this? Currently `configuration-hackage2nix/main.yaml` has `- hpack == 0.35.0`, but I don't seem to understand where that is used explicitly (if it is at all).
