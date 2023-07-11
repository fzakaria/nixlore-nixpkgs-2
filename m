From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 11 Jul 2023 07:45:18 +0000
Message-ID: <225513.c1630319367@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1630319367
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Every time you use `julia.withPackages` with a given list of packages and a given registry snapshot, you will get the exact same result.

Yes, but if you update the registry on a daily / weekly basis, you may get different versions at every nix update even on a stable channel. With `Project.toml + Manifest.toml` all versions are pinned exactly even if you update nix to address e.g. vulnerabilities.

> I don't mind allowing Project.toml as an input. It wouldn't be hard to support and it would be nice to enable the workflow where you pass in an existing one. It might make sense to do as a follow-up though, as this PR is getting rather large.

In my opinion it would be better to implement it straight away. If it's not hard to implement it'll add little to the size of the PR and give a much better experience :-)
