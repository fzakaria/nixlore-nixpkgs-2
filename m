From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc job fails on release
Date: Tue, 15 Sep 2020 02:59:10 +0000
Message-ID: <97170.c692432498@nixpkgs.nixlore.dev>
In-Reply-To: <97170@nixpkgs.nixlore.dev>
References: <97170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97170#issuecomment-692432498
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Stackage LTS mandates use of a package version that's not the latest one, then we generate two copies of the package: the version mandated by LTS and the latest one -- but only the LTS version is actually built by Hydra. So when I updated Nixpkgs to use the latest Pandoc by default, we ended up having a package that's part of the `release.nix` jobset but which didn't list any platforms for Hydra builds.

The solution to this issue is to add a `doDistribute` function to the defnition of Pandoc to ensure that `meta.hydraPlatforms` is set.
