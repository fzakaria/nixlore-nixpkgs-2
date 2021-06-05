From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Sat, 05 Jun 2021 11:55:49 +0000
Message-ID: <125655.c855229317@nixpkgs.nixlore.dev>
In-Reply-To: <125655@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#issuecomment-855229317
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk thanks a lot for your help on this. I think you are right, it's a missing include!
Looking at the cargo-check-hook it seems that checkInputs is not used, am I wrong?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/hooks/cargo-check-hook.sh

In this case the checkPhase has been overidden since it needed to include an environment variable just for the checkPhase.
Here is what I tried.
something with `RUSTFLAGS="-C link-args=\"-I ${libnghttp2.dev}/include\""` it didn't work.
I posted an issue in the original rust library to see if he has more info.
There seems to be something like `link-arg` as well, but I couldn't find how to make it work.
Instead of `RUSTFLAGS` you can pass the flags directly to the command but it seems that if you do that, those flags won't be used for dependencies of dependencies.
This is what I found out so far, not really sure where to go next.
