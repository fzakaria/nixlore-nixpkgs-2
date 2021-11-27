From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage1: copy initrd secrets into place after special mounts
Date: Sat, 27 Nov 2021 16:27:56 +0000
Message-ID: <129449.c980679280@nixpkgs.nixlore.dev>
In-Reply-To: <129449@nixpkgs.nixlore.dev>
References: <129449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129449#issuecomment-980679280
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would that approach be secure in any way? Your initrd is usually unencrypted and so are the secrets inside. Since your secrets are already in your unencrypted initrd in your unencrypted /boot, why not store them in your regular filesystem as well?

@dasJ: Thank you for the review! This PR doesn't change how secrets are stored or where. It is only modifying them in a way to permit the system configuration to keep a copy on one of the special file systems after the initrd is done (to have, for example a clean contract between initrd and runtime where needed secrets are available in `/run`). In the case of my systems, I have a LUKS-encrypted /boot, which keeps the secrets initrd encrypted when powered off and I'm (slowly, sporadically) working on something which keeps them encrypted (e.g. TPM sealed) on the /boot filesystem as well.
