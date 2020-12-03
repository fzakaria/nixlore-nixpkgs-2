From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 07:57:50 +0000
Message-ID: <105709.c737732557@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-737732557
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for package Symbiflow!
> You set `doCheck = false` in some python packages. The package do not have tests?

Welcome!
textX has a custom testing script, so that confused me. I added it in the checkPhase in a later commit.
The only one left is python-prjxray, which is a rather odd package. The entry point into fasm2frames is in another package called utils in the same repo. That one doesn't get added to the wheel when running setup.py . Fortunately symbiflow works without it.
