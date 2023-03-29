From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_coqPackages.ITree:_4.0.0_=E2=86=92_5.1.0?=
Date: Wed, 29 Mar 2023 12:03:41 +0000
Message-ID: <220042.c1488474874@nixpkgs.nixlore.dev>
In-Reply-To: <220042@nixpkgs.nixlore.dev>
References: <220042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220042#issuecomment-1488474874
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updated ITree for Coq 8.13-8.17, but VST depends on it and the latest VST release compatible with Coq 8.13 is VST 2.9, which is not compatible with ITree 5. I can see several solutions:
- change the version selection mechanism so that the version of ITree available in `coqPackages_8_13` stays at 4.0.0,
- patch VST 2.9 with https://github.com/PrincetonUniversity/VST/pull/588/commits/cd020c2027d309e72c4ebdb12522205731fd4062 + https://github.com/PrincetonUniversity/VST/pull/588/commits/cd020c2027d309e72c4ebdb12522205731fd4062 for compatibility with ITree 5,
- override the ITree version when building VST 2.9 for Coq 8.13,
- use the vendored ITree when building VST 2.9 for Coq 8.13 (I don't like this option).
