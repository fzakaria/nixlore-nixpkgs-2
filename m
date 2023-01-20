From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Fri, 20 Jan 2023 03:18:38 +0000
Message-ID: <211673.c1397877562@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#issuecomment-1397877562
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see uboot update and not pin for espressobin.  But that's a bit of a higher level call than I can make.
Upstream ATF also applies, but the build process is backward from the rockchips: instead of the RK process of building ATF and including it in u-boot, the Marvell chip uses u-boot's bin as an input, along with wtmi_app from Mox, two more marvell git repos, and the ATF code.
The Mox code is *probably* free software, but I can't find a license on their repo.  The repo is intended for the Mox Turris, but the wtmi is useful for the espressobin (these share the SOC). 

To be truly useful, there is additional packaging work (that I hope to do) for armTrustedFirmwareA3700 and maybe the mv-ddr-marvell (gpl2+) and a3700-utils-marvell (bsd 3-clause) repos.
