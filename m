From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lower than expected battery life on NixOS
Date: Wed, 18 Jan 2023 17:18:18 +0000
Message-ID: <211345.c1387439246@nixpkgs.nixlore.dev>
In-Reply-To: <211345@nixpkgs.nixlore.dev>
References: <211345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211345#issuecomment-1387439246
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all of the benefit that TLP had, at least on my machine, was achieved by allowing the disk controllers to enter power saving mode. I don't use TLP any more and instead set `ahci.mobile_lpm_policy=3` on the kernel command-line. It might be a good idea to make this default using `CONFIG_SATA_MOBILE_LPM_POLICY=3`, like Fedora does.
