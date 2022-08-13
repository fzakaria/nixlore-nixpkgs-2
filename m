From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial-builders.nix: Add input argument `passthru` to makeSetupHook
Date: Sat, 13 Aug 2022 09:08:24 +0000
Message-ID: <186323.c1214059983@nixpkgs.nixlore.dev>
In-Reply-To: <186323@nixpkgs.nixlore.dev>
References: <186323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186323#issuecomment-1214059983
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it now. Some hooks end up specifying  `passthru` inside `substitutions`, causing conflict when another `passthru = { }` is specified by the inheritance of the default value.

To deprecate the `substitutions.passthru`, we'll have to correct all the hooks using such pattern. If the `substitutions` attribute set contains nothing else, the build script of the hook will change, leading to the change of the derivation hash. One such hook is `wrapGApps`, the change of which will definitely trigger a mass rebuild.
