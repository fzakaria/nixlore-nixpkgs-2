From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin: introduce darwinArch, apply in {cc,bintools}-wrappers
Date: Fri, 19 Mar 2021 10:07:21 +0000
Message-ID: <114817.c802709527@nixpkgs.nixlore.dev>
In-Reply-To: <114817@nixpkgs.nixlore.dev>
References: <114817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114817#issuecomment-802709527
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `llvmPackages_11.compiler-rt` and the problem seems to come from the intermediate `.a` archives having multiple architectures. More broadly, I think this PR will interfere with universal binaries and `compiler-rt` just happens to be the one I noticed. I infer that `-arch` flags combine, which means this should be providing a default value, not always passing a value.
