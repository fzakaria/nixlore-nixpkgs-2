From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis,nixos/clevis-luks-askpass: add tpm2 policy tools to initrd
Date: Sun, 13 Dec 2026 00:18:34 +0000
Message-ID: <601558.c7662691630@nixpkgs.nixlore.dev>
In-Reply-To: <601558@nixpkgs.nixlore.dev>
References: <601558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601558#issuecomment-7662691630
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clevisLuksAskpassFallback sometimes hangs on my machine: 1 of 4 runs on master, 2 of 3 runs with this PR but seems like Hydra passes on master.

In each hang, the test types password as soon as `Please enter passphrase` appears on the console. cryptsetup then logs `Failed to activate with specified passphrase. (Passphrase incorrect?)` and asks again. The test types only once, so the boot waits until the build is killed.
I can paste the cryptsetup log line if wanted.
