From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Tue, 04 Oct 2022 17:55:19 +0000
Message-ID: <189676.c1267357108@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1267357108
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One weird thing though, if I add os.unlink("/tmp/canokey-file") before the second boot the test still passes for some reason. 

Seems the private key of the virtual card is hard-coded.
https://github.com/canokeys/canokey-core/blob/56182bb4e8b0566954dff4e9af9762b26f580594/virt-card/fabrication.c
