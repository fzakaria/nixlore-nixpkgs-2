From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilog: 11.0 -> 12.0
Date: Sat, 06 May 2023 07:41:05 +0000
Message-ID: <229364.c1537080127@nixpkgs.nixlore.dev>
In-Reply-To: <229364@nixpkgs.nixlore.dev>
References: <229364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229364#issuecomment-1537080127
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, i enabled into `doCheck` and `doInstallCheck` in this diff, so of course the failures are new (duh). i verified that `doInstallCheck = true;` fails on the current 11.0 package (br_gh99x, sv_macro3b, sv_immediate_assume, and a few other tests) -- so this isn't a regression.

so, i figure this PR can:
- just enable just the (working) `doCheck` which seems to be at parity with other packaging of this version.
- open issues for the failing tests upstream and link them as blockers for enabling the `doInstallCheck`.

let me know if that makes sense 🙂
