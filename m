From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Tue, 18 Apr 2023 21:02:54 +0000
Message-ID: <219778.c1513791497@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1513791497
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela When trying to build jaxlib 0.4.7 from source I faced a build failure at the `preBuild` phase.
More precisely, linking the protobuf lib in `../output/external/org_tensorflow` was failing because this folder doesn't exist.
I removed this patch and it built succesfully.

It seems to come from [this upstream commit](https://github.com/google/jax/commit/172a831219aa7d3524c0c8b5779dc29597a05810).
