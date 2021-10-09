From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] validatePkgConfig: fix cross-compilation
Date: Sat, 09 Oct 2021 13:44:30 +0000
Message-ID: <141072.c939299702@nixpkgs.nixlore.dev>
In-Reply-To: <141072@nixpkgs.nixlore.dev>
References: <141072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141072#issuecomment-939299702
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change puts a `buildPackages` package in `propagated-build-inputs`, which seems like it would not work with `strictDeps` enabled.

From what I've seen before, a setup hook should always be put in `buildInputs`, because it can decide by itself what kind of dependency it adds to the derivation. This is somewhat unintuitive because you already know that it will only add native dependencies, but setup hooks are generic and should be capable of adding `buildInputs` as well, for example. So setup hooks are more like mix-ins, becoming part of your own derivation, rather than wrappers that merely augment a dependency.
