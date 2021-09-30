From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 30 Sep 2021 14:46:14 +0000
Message-ID: <124556.r767966764@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#pullrequestreview-767966764
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks promising.

Could you add tests?

 - some examples to test the behavior
 - some means of ensuring memory safety
    - running the examples in `valgrind`; might not catch everything
    - running a static analysis on the generated code for the examples (don't know which tool to use. Any suggestions?)
    - adding some golden tests, comparing the generated code to known-correct generated code. This way memory safety of the generated code can be checked by hand, at least for some inputs
 
You can add a derivation that runs these tests in the same directory as the implementation and `callPackage` it from `pkgs/test/default.nix`.
