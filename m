From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Thu, 07 Jul 2022 16:13:46 +0000
Message-ID: <176661.c1177872920@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1177872920
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, 225 out of 1619 packages built with 27 failures. I’ve noticed a number of the failures are due to trying to listen on localhost for connections during testing and failing (due to my having `sandbox = relaxed` in `nix.conf`). I did notice that e.g., butler is failing because it cannot find `Cocoa.h`, but it doesn’t declare any Darwin-specific `buildInputs` at all. I assume there will need to be a round of cleanup to fix Darwin build failures due to situations like that.
