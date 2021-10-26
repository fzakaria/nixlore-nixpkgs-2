From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqeal: master, add dependency
Date: Tue, 26 Oct 2021 08:54:06 +0000
Message-ID: <142858.c951725784@nixpkgs.nixlore.dev>
In-Reply-To: <142858@nixpkgs.nixlore.dev>
References: <142858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142858#issuecomment-951725784
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would tend to disagree with @CohenCyril on the unconditional dependency addition. Here is an example package which adds a dependency depending on the version that is being built: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/coq-modules/extructures/default.nix

However, instead of using `versionAtLeast ...`, use `lib.versions.isGt "1.0" o.version || o.version == "dev"` (assuming that the next version of CoqEAL will be at least 1.1 given the feature addition).
