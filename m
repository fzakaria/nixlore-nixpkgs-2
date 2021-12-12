From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Sun, 12 Dec 2021 14:05:26 +0000
Message-ID: <146467.c991904417@nixpkgs.nixlore.dev>
In-Reply-To: <146467@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#issuecomment-991904417
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just copied the pattern from other tests

Well, other tests check for functionality in a VM, we only check build products after we have booted into a VM.

You could either

* check inside the testScript the build products (in our case, PAM files) without booting the VM
* use something like `pkgs-tests` and move the formatting logic of PAM into its own function.

EDIT:L I'm open to other, better ideas though :)
