From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 03:55:17 +0000
Message-ID: <211673.c1401361667@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#issuecomment-1401361667
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify some asked questions:
"mox-boot-builder" builds BL32, code that runs in the secure world of an armv8 processor, for the armada 3720.  This also enables a hardware RNG that the vendor firmware does not expose.
I have produced and used firmware for both v5 and v7 versions of the espressobin from u-boot 2023.01, TF-A 2.8, wtmi_app.bin 2022.06.11-7-g0290b2c, marvell DDR and Marvell A3700-utils; I have not done so in the declarative Nix way. TF-A seems to want to reach into the DDR and utils repos and call git commands on them, rather than just receive files.  Maybe this can be resolved by including a patch on the Makefile in Nix?  Open to suggestion
I am attempting to work with the turris repo developers to tag their code with a license.
