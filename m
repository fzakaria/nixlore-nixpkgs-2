From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Fri, 21 Apr 2023 15:19:22 +0000
Message-ID: <225748.c1517990965@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1517990965
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` led me here.

I've been using bazel within a `buildFHSUserEnv` which suddenly started failing.
the failure seems to be related to this upstream issue: https://github.com/GoogleChromeLabs/bubblewrap/issues/611

~switching to using `buildFHSEnvChroot` got me back to a working situation for now.~
using `unsharePid` got me a a working situation.
