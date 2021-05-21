From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Fri, 21 May 2021 19:46:19 +0000
Message-ID: <116168.c846209053@nixpkgs.nixlore.dev>
In-Reply-To: <116168@nixpkgs.nixlore.dev>
References: <116168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116168#issuecomment-846209053
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we actually have a better way of doing it than patching it out :S

It's more interesting than that. If I remove `extras_require={ "bus": ["cocotb_bus"] }` from `setup.py` it still somehow creeps back in and I see the following error:
```
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/tmp/nix-build-python3.8-cocotb-1.5.2.drv-0/cocotb-1.5.2/dist /tmp/nix-build-python3.8-cocotb-1.5.2.drv-0/cocotb-1.5.2
Processing ./cocotb-1.5.2-cp38-cp38-linux_aarch64.whl
ERROR: Could not find a version that satisfies the requirement cocotb-bus<1.0 (from cocotb)
ERROR: No matching distribution found for cocotb-bus<1.0
```
So I don't think the culprit is in the setup.py.
