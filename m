From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Wed, 16 Mar 2022 05:43:51 +0000
Message-ID: <149241.c1068754752@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-1068754752
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if renaming `reusePassphrases` would be appropriate since it is applicable to more than just unlocking a disk with the help of a FIDO2 device, where `reusePin` may make more sense. You do make a good point about the salt as well, that the entire passphrase consists of an optional salt, pin if required by the device, and what the FIDO2 device provides, so reusing a passphrase in this context could mean saving the pin and salt for other disks to use. Potentially, something like `fido2luks print-secret` could be used to just save the final secret for unlocking the disk, but I believe that would mean the same `fido2luks` credential would need to be used for each disk (is that an anti-pattern?).
