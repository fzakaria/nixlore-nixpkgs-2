From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add support for build kinds
Date: Sun, 19 Mar 2023 22:07:08 +0000
Message-ID: <221440.c1475413174@nixpkgs.nixlore.dev>
In-Reply-To: <221440@nixpkgs.nixlore.dev>
References: <221440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221440#issuecomment-1475413174
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now passes the `buildRustCrate` test suite. Other than working on a crate2nix pr, only two things left:

1. a. `bench` and `test` produce the same output when building with no change in harness. Because there is no such thing as profiles for `buildRustCrate` there thus will be duplicate builds. Can we detect when this occurs and skip?
   b. As a result, when auto discovering, only need to build it once (since we know `harness = true`). Thus, the install phase should copy/symlink the binary to the correct place.
2. Need to write some more tests for all the new kinds & combinations of kinds introduced
