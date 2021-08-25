From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: unvendor curl dependency
Date: Wed, 25 Aug 2021 23:45:18 +0000
Message-ID: <135030.c905948456@nixpkgs.nixlore.dev>
In-Reply-To: <135030@nixpkgs.nixlore.dev>
References: <135030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135030#issuecomment-905948456
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so just adding SystemConfiguration to the buildInputs is one way to fix the build on darwin, it definitely does compile curl and takes in total about 12 min.

I've researched the issue a bit more, and https://github.com/alexcrichton/curl-rust/blob/master/curl-sys/build.rs#L26
Unless static-curl is explicitely enabled, it will try to do dynamic linking. Most of the crates don't do static-curl by default, so that is why so far there hasn't been the need for an override (this is why I couldn't find how to do the same as OPEN_SSL_NO_VENDOR = 1).

I tested with the fixes in this PR and weirdly enough, build time is similar. I thought it would be a little faster if you didn't have to build curl (it could be due to something else that was running on my computer at that time).

I originally misunderstood that PR to be about building crates with cargo-c that would depend on curl, actually the problem was with building cargo-c itself.

[Optional] if you feel inclined, would you mind runnning nixpkgs-fmt ?

Since this fixes a problem on staging next, would you mind targeting staging-next ?

One more thing I noticed, which might not be a problem, but there is a small version conflict between the version we are providing ("7.76.1" and the version it is looking for "curl-sys v0.4.45+curl-7.78.0"). I'm sure curl is stable enough that it won't matter, but I'm leaving this here so people can find it in the future).

LGTM !
