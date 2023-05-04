From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 09:17:48 +0000
Message-ID: <229770.r1412623623@nixpkgs.nixlore.dev>
In-Reply-To: <229770@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#pullrequestreview-1412623623
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution @Misterio77! I have suggested some small changes to the documentation.

A few thoughts:
- The name `buildDartPackage` may give the impression that Nix is used to replace pub, similar to how NodeJS and Python dependencies are all packaged manually. We do not do this, which is probably for the best - version constraints would be a nightmare. As far as I understand, this new derivation function is only really useful for applications. Perhaps the name `buildDartApplication` instead?
- I'm not very sold on the hooks system here. Was there a specific reason for it? It seems to discourage granularity: I think any derivation that needs to build a Dart executable should do so in a dedicated derivation, so that modifications to either the Dart derivation or main derivation do not cause rebuilds of the other.
- I would like to see support for the different methods of Dart compilation (AOT snapshot, JIT snapshot, kernel). AOT snapshots will save space if many use the same Dart SDK, and JIT can be more performant for certain use cases. Kernel may be useful if someone needs to use the resultant binary on another device.
- `buildFlutterApplication` does not have a default hash argument. It will fail to evaluate if none is given, but a fake hash will be used if the given hash is blank. This was modeled after `buildNpmPackage`. I don't mind either way, but the Flutter and Dart behavior should probably be kept consistent.
- Shouldn't the documentation for `buildFlutterApplication` be in a separate PR?
