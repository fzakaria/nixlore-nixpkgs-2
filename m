From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 07:54:17 +0000
Message-ID: <100660.r510224612@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#pullrequestreview-510224612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few comments:

1. Double invocation
   - You mention twice that subsequent runs my result in different output hashes. If our situation is so awful, putting it in the docs is a kind of "recommendation" to keep using this method, so perhaps it'll be better not to document this?
   - Why do you use `src = ./.`;? I thought this is a guide that teaches people how to contribute java packages to Nixpkgs.

2. `buildMaven`
   - It should be made clear that a Nixpkgs contributor needs to download the project's source code, and run `mvn org...` in the project's root directory, or where ever the mvn entry point file (`pom.xml`?) is.
   - You kind of mix the "build" sections.

3. General
   - I'd start this document by writing that the derivation one would `callPackage` to should look like the derivation in the end.
   - Isn't `pom.xml` a file that all maven projects need?
   - So what `build.repo` returns is the value `repository` should get? (If the answer is yes, then you should make it clearer :))
   - Perhaps it'd be better to just give two full examples of using `buildMaven` and using the double invocation (if we'd decide it's good to even document it).

Oh and I know you hate docbook, so am I. But, there's 1 advantage in docbook that's not available in our (current) markdown format: Take a look here:

https://github.com/NixOS/nixpkgs/blob/0826f2efaed5c64d3c574f87dd4dcf978207f576/doc/languages-frameworks/go.xml#L39-L68

And here: https://nixos.org/manual/nixpkgs/unstable/#ex-buildGoModule-1

Docbook can link lines in source code to documentation, which is really nice.
