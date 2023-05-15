From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: 2022-10-13 -> 2023-05-13
Date: Mon, 15 May 2023 07:45:48 +0000
Message-ID: <231752.c1547350085@nixpkgs.nixlore.dev>
In-Reply-To: <231752@nixpkgs.nixlore.dev>
References: <231752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231752#issuecomment-1547350085
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just trying to understand the changes:

* `make-build-reproducible.patch` updates the `build.rs` to use hardcoded variables for the git rev, build time and repo URL.
* `update.sh` uses the Github API to obtain the latest commit rev and updates the nix expression and `make-build-reproducible.patch` to reflect the current date and commit rev.
* I'm not quite sure what the `passthru` is doing. Does this automatically run the `update.sh` script to check for changes?
* Is it possible to schedule a daily/weekly run of the `update.sh` script and create automated PRs if something changed?
