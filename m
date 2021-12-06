From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Mon, 06 Dec 2021 21:02:38 +0000
Message-ID: <124556.c987207577@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-987207577
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having golden tests checking the C source code has some advantages:
- They serve as examples/documentation of how makeBinaryWrapper can be used, and what the C output looks like.
- Whenever makeBinaryWrapper changes, you can also see how it has affected the C code in the git history, which also makes it easier to track changes to the generated C code.

I agree that there should (also) be tests to verify the effects of the wrappers, although doing this in a general way is a bit more tricky. How would we verify that the wrapper didn't modify some unexpected environment variable? I guess we could take a snapshot of the entire environment and print it out, for use in the golden tests. Is this reproducible across macOS and Linux? Or would we need different golden tests for different platforms?
