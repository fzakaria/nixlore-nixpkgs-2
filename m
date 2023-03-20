From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add support for build kinds
Date: Mon, 20 Mar 2023 19:40:02 +0000
Message-ID: <221440.c1476829800@nixpkgs.nixlore.dev>
In-Reply-To: <221440@nixpkgs.nixlore.dev>
References: <221440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221440#issuecomment-1476829800
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. a. `bench` and `test` produce the same output when building with no change in harness. Because there is no such thing as profiles for `buildRustCrate` there thus will be duplicate builds. Can we detect when this occurs and skip?
>        b. As a result, when auto discovering, only need to build it once (since we know `harness = true`). Thus, the install phase should copy/symlink the binary to the correct place.
> 
>     2. Need to write some more tests for all the new kinds & combinations of kinds introduced

These both still apply but would especially like some second input on the first issue. The design of the API and the code won't change nonetheless so still ready for a review.
