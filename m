From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: allow running scripts
Date: Sun, 06 Nov 2022 13:59:51 +0000
Message-ID: <198950.c1304807806@nixpkgs.nixlore.dev>
In-Reply-To: <198950@nixpkgs.nixlore.dev>
References: <198950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198950#issuecomment-1304807806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like this is just addressing the symptom rather than the actual problem. I think there should be a way to override the flags as a whole rather than special casing a particular flag.

Overwriting defaultYarnFlags as whole is bad because you must always supply ``--offline`` or it won't work. 

> In fact, I think having it on by default is wrong and users should opt in to ignoring engine version mismatches or they should instead override the nodejs version used by yarn2nix.

This just ends up in micromanaging a setting which has almost no impact on our packaging. Developers like to pin this or set to overly strict version ranges with no reason even if older/newer nodejs version work totally fine. Then we must change the nodejs version and have even less cache hits because all modules are duplicated across versions.
