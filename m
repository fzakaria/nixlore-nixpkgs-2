From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 16 Nov 2023 03:53:17 +0000
Message-ID: <225513.c1813749382@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1813749382
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And a bit bike shedding: I see that julia is wrapped twice, first as juliaWrapped, then into julia-env, is this a hard requirement of the implementation?

The first wrapper just merges `withPackages` attribute into each of `julia-*bin/julia` (same as passthruFun in python), the juliaWrapEnv is utilized(wrapping the julia)only when you invoke julia_xxx-bin.`withPackages` ["xx"]. The ambiguity lies in the different implications of mkJuliaEnv and WrapJulia.
