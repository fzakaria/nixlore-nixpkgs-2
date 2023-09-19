From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix javascript evaluation
Date: Tue, 19 Sep 2023 19:52:01 +0000
Message-ID: <246830.c1726379636@nixpkgs.nixlore.dev>
In-Reply-To: <246830@nixpkgs.nixlore.dev>
References: <246830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246830#issuecomment-1726379636
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i see the perl scripts on other gradle builds and wow that looks painful, the process is quite simple

Ah, you're new here.

Yes, you've completed the warm-up: building in an environment where Gradle has full access to network and your user cache. Nix derivations need to build when they have neither, which means for Gradle packages, pre-fetching any dependencies, stuffing them in a fixed-output derivation, and then coercing the build script into pulling dependencies from that FOD instead of from the network. Hence the Perl script.

Even after dealing with that and any complications specific to this project, you still haven't built a source derivation. You've built a derivation that, instead of pulling 316 JARs from parts unknown, builds 2 JARs from source (MapTool and dicelib) and pulls 314 JARs from parts unknown. Not a huge improvement. It can be justified if we're patching the source code of MapTool only, but (A) we're not and (B) Java packages are relatively easy to post-patch anyway by editing the JARs after the install phase.

Java packaging in Nixpkgs is just a mess. There are a few Maven-to-Nix helpers of varying maturity levels floating out there, but POMs are at least declarative, whereas Gradle build scripts are Turing-complete, which makes `gradle2nix` a boondoggle for anything complicated. A binary derivation is probably the best we can do at the moment.
