From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Wed, 05 Oct 2022 04:48:38 +0000
Message-ID: <189676.c1267936265@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1267936265
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens 
>     1. This "blocked" startup in such a way that the usual hidpi font didn't kick in until after I performed the auth.
>     2. I didn't see any prompt on screen, I just noticed the yubikey flashing at me.

I believe that's unrelated and deserves an individual issue about systemd-initrd. You could try to shuffle around the loading order of your graphics driver, between `boot.{,initrd.{available,}}kernelModules`.

This PR is not just about systemd-initrd. Currently on master, even full systemd package doesn't support FIDO2 enrolling.
