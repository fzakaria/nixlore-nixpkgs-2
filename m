From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Fri, 14 Jul 2023 11:39:42 +0000
Message-ID: <243432.c1635737984@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1635737984
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr, these upstream lockfiles are busted and need to be deleted+regenerated. They contain hardly any `resolved` URLs or `integrity` hashes which are required to be able to cache them

The connect-es repo only works now because the package-lock.json in the latest release had that info, but it has since disappeared in the main branch since https://github.com/bufbuild/connect-es/commit/411bba56a53310dd510c1a0bbd65629b7141b4f5

You'll probably either need to vendor a working package-lock.json or bug upstream to fix their package-lock.json files (are they using some old npm version or something? why would that information disappear?)

We definitely need to have a better error message for this case in prefetch-npm-deps though, so I'll open a PR in a bit to detect and error out in this scenario
