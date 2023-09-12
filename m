From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce a bazel-wrapper
Date: Tue, 12 Sep 2023 23:50:04 +0000
Message-ID: <226049.c1716717351@nixpkgs.nixlore.dev>
In-Reply-To: <226049@nixpkgs.nixlore.dev>
References: <226049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226049#issuecomment-1716717351
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skimmed through this again after the notification, and I realize I may have misunderstood what is being proposed here. Is this issue only about using the nix-packaged Bazel outside nix-build, or is this also about fixing the effectively unusable (at least when it comes to tf, tfp, xla in nixpkgs) `buildBazelPackage`?

Btw, @aaronmondal you mention `bzlmd`. Do you know if the lockfile it generates includes the transitive dependencies/can it be used same as `Cargo.lock` or `poetry.lock`? In the context of tf/tfp/xla, could we write a `bzlmodHook`, similar to `cargoSetupHook`, and just re-use the bazel-generated lock file to fetchurl all the dependencies tf might want during the nix-build?
