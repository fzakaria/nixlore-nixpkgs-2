From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: disable systemd-gpt-auto-generator by default
Date: Sat, 25 Dec 2021 21:50:52 +0000
Message-ID: <146497.c1001075316@nixpkgs.nixlore.dev>
In-Reply-To: <146497@nixpkgs.nixlore.dev>
References: <146497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146497#issuecomment-1001075316
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting `root=` cmdline var disables the root logic 
https://www.freedesktop.org/software/systemd/man/systemd-gpt-auto-generator.html#root= 
https://github.com/systemd/systemd/blob/master/src/gpt-auto-generator/gpt-auto-generator.c#L822

however that will interact with https://www.freedesktop.org/software/systemd/man/systemd-fstab-generator.html#root=
if the fstab generator is enabled, i also do not know what the root= should be for zfs volumes

so i'd rather disable this for now at least until we use systemd for init

pinging @ElvishJerricco to make him aware of this pr due to https://github.com/NixOS/nixpkgs/pull/120015
