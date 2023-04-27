From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Thu, 27 Apr 2023 15:53:15 +0000
Message-ID: <227420.r1404398653@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#pullrequestreview-1404398653
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Both `torch.compile` and the torchvision tests work for me (torchvision complains about wrong shapes, but the cudnn part works).
- [x] We track the controversy around the vendored libraries in https://github.com/NixOS/nixpkgs/issues/227748
- [x] Clang and other `llvmPackages`' rebuilds are triggered by updating `lit` from `buildPythonApplication` to `buildPythonPackage` followed by `toPythonApplication`. The failures in the previous `nixpkgs-review`  were caused by updating the major version of `lit` from `15` to `16`. That change was reverted. We tested the clang build manually somewhere midway and confirmed that it succeeds. Running another nixpkgs-review is quite costly, I think we can spare it

I think this is ready to be merged

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
