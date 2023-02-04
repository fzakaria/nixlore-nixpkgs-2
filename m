From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 11.2.3 -> 11.3.4
Date: Sat, 04 Feb 2023 19:33:55 +0000
Message-ID: <214425.c1416832973@nixpkgs.nixlore.dev>
In-Reply-To: <214425@nixpkgs.nixlore.dev>
References: <214425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214425#issuecomment-1416832973
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The loader issue does not occur on:
* NixOS (impure build: clone teleport, `yarn install`, `yarn build-ui-oss`)
* NixOS (derivation)
* Darwin (impure build)

The issue is present:
* Darwin (derivation)

Still not sure where the problem lies. The tree of `node_modules` installed by impure `yarn install --frozen-lockfile` vs the derivation seems identical.
