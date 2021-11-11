From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] amis: enable setting ami boot mode on registration
Date: Thu, 11 Nov 2021 00:38:11 +0000
Message-ID: <145442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145442
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is important since legacy bios mode is still the default for Intel and AMD based instances on AWS. That is, even if your image is setup to use UEFI on the OS level, the AMI will still use BIOS unless the boot mode is explicitly set during registration.

###### Things done

Built and uploaded both kinds of AMIs, regular and ZFS using `ec2.efi = true` and ensured they both booted fine. Also tested `systemctl kexec` as a bonus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145442
base-commit: 72eda5248a71641b552ca8bed598c2f5df2ef67f
