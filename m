From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Sun, 19 Feb 2023 18:51:43 +0000
Message-ID: <214383.c1436064390@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1436064390
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this PR (with the current PATCH) be merged independently of fixing the outstanding `cryptsetup` issues?
I have a server running 22.11 that is affected by the underlying library path issue, and it is fixed by applying the patch. I'm using systemd credentials protected by the TPM for a number of services including `systemd-networkd.service` and `nix-daemon.service`, and since systemd fails starting the services which use `LoadCredentialEncrypted` without the patch the affected server was not accessible anymore.
I'm currently using an overlay to include the patch, but it would be more convenient for me if this PR is merged. OTOH, I understand if my use case is too specific and you'd rather fix the cryptsetup failure as well in this PR.
