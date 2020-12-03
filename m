From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 14:07:05 +0000
Message-ID: <105709.c738015719@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-738015719
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I did, only simple examples, though. But there's one package missing, symbiflow-arch-defs. I didn't add it because unarchived it's about ~20GiB, archived it's about 900MiB

I was actually wondering why I didn't found `symbiflow_synth` & other binaries. Do these binaries are needed to run synthesis?

Note: you can add `meta.hydraPlatforms = [];` to the package in order to prevent Hydra from building it because it doesn't make much sense to build such packages on hydra indeed.
But I'm not sure if this package is useful in nixpkgs, it looks like a tests set, right? Or does it ship architectures details used for synthesis?

(I think it may be a good idea to install all archs by default (for instance by checking if `archs == []` to avoid hardcoding the full list in the nix file), if you ever publish this package.)
