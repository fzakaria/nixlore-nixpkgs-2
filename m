From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Sat, 01 Apr 2023 01:45:53 +0000
Message-ID: <224150.c1492783848@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1492783848
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: possible relation to the libstdc++ mismatch issue

So far we've only observed runtime issues (a process loads gcc11's libstdc++, then dlopen's a library that seeks for symbols from gcc12's libstdc++). Your error message mentions `ld`, so it's a new one, but let's see further.

- [ ] Could you check if https://github.com/NixOS/nixpkgs/pull/223664 maybe helps?
- [ ] Let's see which dependencies were built successfully, and what toolchains the failed derivations were using. A nixpkgs-review + logs would be great [^1]

[^1]: This script for gisting failed logs may come in handy: https://gist.github.com/ConnorBaker/b32a7f69d318e3f338b6b4fedeef37ef, e.g.
      
      ```bash
      (nixpkgs-review pr 224150 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }' --post-result --eval local --no-shell |& tee XXXX.log) && ./nixpkgs_review_failure_helper.sh XXXX.log
      ```
      or
      ```bash
      (nixpkgs-review pr 224150 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; }' --post-result --eval local --no-shell |& tee XXXX.log) && ./nixpkgs_review_failure_helper.sh XXXX.log
      ```
