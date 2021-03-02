From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Tue, 02 Mar 2021 13:15:42 +0000
Message-ID: <98030.c788900633@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-788900633
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I didn't get notification of your subsequent messages =/

The lib works for me locally. I use it as part of a nix-shell environment and have used both nim and lua bindings with it.

There are no actual unit tests. It seems the closest thing to a test is the examples.

The examples in 3.5.0 have a bug that prevents them being used to demonstrate the library.
[This PR](https://github.com/raysan5/raylib/pull/1470) fixes it, but there hasn't been a release that includes it.
I doubt there's any value in including the patch as the examples shouldn't be shipped with the lib.

If you want to test, you can apply the patch and re-enable compiling the examples by removing ["-DBUILD_EXAMPLES=OFF" on line 30](https://github.com/NixOS/nixpkgs/pull/98030/files#diff-838e9b7462f672bffed6da564f8bc74eac907daf6eaf7c4b3720c1f7117dc056R30).
