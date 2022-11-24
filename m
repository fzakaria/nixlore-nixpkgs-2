From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Thu, 24 Nov 2022 00:35:23 +0000
Message-ID: <201798.c1325804172@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1325804172
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok - with this latest amend I've gotten `sl web` working. In doing so I had to refactor the derivation into a couple of intermediates that are then joined:
- ("sapling-isl") Extract the `buildPythonPackage` (till this point, the only derivation in the PR)
- ("sapling-main") Add another derivation to build the ISL server via `yarn --offline` along with `fetchYarnDeps`

The results of the above are then copied into the final complete derivation.
