From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 02 Mar 2021 02:33:46 +0000
Message-ID: <112477.c788529833@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-788529833
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mix was throwing a different error, but not exactly sure

It seems to use some git commands in dep.ex when validating the repository so I assume we either have to disable that or make the .git directory available

For make_deterministic_repo global availability: It's possible to simply copy the bash function and make a script that calls it `make_deterministic_repo() { ... } make_deterministic_repo "$@"`, writeShellScriptBin and then use that script from path in the fetchgit script aswell
