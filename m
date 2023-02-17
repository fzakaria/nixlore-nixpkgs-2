From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beam/fetch-mix-deps: replace mixEnv with MIX_ENV
Date: Fri, 17 Feb 2023 15:41:19 +0000
Message-ID: <216818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216818
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beam/fetch-mix-deps: replace mixEnv with MIX_ENV

* Currently, when fetchMixDeps is executed without mixEnv argument. "mixEnv" envvar is empty at installPhase, instead of having value "prod". This happens because optional attrs values are not included in @attrs variable. Thrus being necessary to replace mixEnv for MIX_ENV, which holds value "prod".

* Reference: https://github.com/NixOS/nixpkgs/pull/216214#issuecomment-1434737238

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216818
base-commit: 3a9a21312dc4c63d48e72bf3c48161fb326b4ddf
