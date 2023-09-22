From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: 2.7.18.6 -> 2.7.18.7
Date: Fri, 22 Sep 2023 04:11:02 +0000
Message-ID: <256132.c1730775510@nixpkgs.nixlore.dev>
In-Reply-To: <256132@nixpkgs.nixlore.dev>
References: <256132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256132#issuecomment-1730775510
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traced a break in one of resholve's deps back to this bump. Just leaving breadcrumbs for others:

Result of `nixpkgs-review pr 256132` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- rubyPackages.libv8
- rubyPackages_2_7.libv8
- rubyPackages_3_0.libv8
- rubyPackages_3_1.libv8
- rubyPackages_3_2.libv8
- rubyPackages_3_3.libv8

  26 packages failed to build:

- aaxtomp3
- arch-install-scripts
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- dgoss
- git-ftp
- ix
- locate-dominating-file
- mons
- msmtp
- nixops
- nixops.dist
- oni2
- packcc
- pdf2odt
- pdfmm
- resholve
- resholve.dist
- s0ix-selftest-tool
- shunit2
- wgnord
- wsl-vpnkit
- yadm
- zxfer

  25 packages built:

- afl
- cassandra (cassandra_3_11)
- cassandra_3_0
- fahcontrol
- fdr
- geda
- hexio
- linuxKernel.packages.linux_4_14.hyperv-daemons
- linuxKernel.packages.linux_4_14.hyperv-daemons.bin
- linuxKernel.packages.linux_4_14.hyperv-daemons.lib
- linuxPackages_4_14_hardened.hyperv-daemons (linuxKernel.packages.linux_4_14_hardened.hyperv-daemons)
- linuxPackages_4_14_hardened.hyperv-daemons.bin (linuxKernel.packages.linux_4_14_hardened.hyperv-daemons.bin)
- linuxPackages_4_14_hardened.hyperv-daemons.lib (linuxKernel.packages.linux_4_14_hardened.hyperv-daemons.lib)
- manta
- neard
- neard.dev
- pam_usb
- platypus
- python2 (python27)
- python2Full (python27Full)
- rabbitmq-java-client
- retrofe
- storm
- strelka
- xtrlock-pam

Most of the failures are fixed in #256612, with the exception of:

- nixops
- nixops.dist
- oni2
