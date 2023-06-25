From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 25 Jun 2023 16:26:23 +0000
Message-ID: <225513.c1606150374@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1606150374
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The downloaded artifacts don't work without standard FHS wrapping

Using BuildFHS doesn't mean you can solve the artifacts completely. You must set the correct version for an artifact, such as Pango,  libxx, but that depends on your nixpkgs' channel version/date.
For the trade-off solution, we can also add an option to let the users choose whether to use the FUSEnv or buildEnv.
 - `FUSEnv` vs  `patchelf manually`
   - https://github.com/JuliaCN/Julia2Nix.jl/blob/main/nix/julia2nix/overlays/patches/gr.nix
   - https://github.com/JuliaCN/Julia2Nix.jl/blob/main/nix/julia2nix/packages/fhs/default.nix

I like the approach of `Overrides.toml` in this PR. We could aslo map a related path of nixpkgs from artifacts to overrides.toml, not only decreasing the download bandwidth from the artifacts.

But this presupposes that we have a correct mapping library that can be adapted to nixpkgs, which requires some testing but is definitely worth it.

> I also had to define some environment variables to make packages using fontconfig (e.g. Images) work, see

Can be sure this patch works.
