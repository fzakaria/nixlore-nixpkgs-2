From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sun, 14 May 2023 09:04:03 +0000
Message-ID: <210685.c1546849830@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#issuecomment-1546849830
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am travelling right now so i can not check in detail, but it might be that there is no graphical environment available in the ofborg script making plots fail.

I don't think this is the issue: the evaluation was successful until yesterday when I fixed two merge conflicts
1. A release note entry (no code change)
2. A couple of days ago `julia_19` was added to `master`. So I wrapped it as the others
```julia
+  julia_19-bin = wrapJulia (callPackage ../development/compilers/julia/1.9-bin.nix { });
```
Also, there's no plot involved in the evaluation.

Can it be a false failure?
