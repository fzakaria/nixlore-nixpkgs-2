From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Acme kills system build if it needs to renew certs and then refuses to renew with onlySSL option.
Date: Tue, 07 Feb 2023 21:10:17 +0000
Message-ID: <215124.c1421455636@nixpkgs.nixlore.dev>
In-Reply-To: <215124@nixpkgs.nixlore.dev>
References: <215124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215124#issuecomment-1421455636
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there. Exit code 11 is only meant to occur if online renewal fails and a renew is absolutely required. The fact that you have gotten to day 0 may be indicative that the ACME service has been failing for quite a while.

If you look at the full log for the service with `journalctl -e -u acme-dev.jolharg.com.service` you should see some output from the `lego` command and hopefully a reason for this failure.

Fwiw, the service failing if your cert requires renewal and cannot be renewed is [expected + intended behaviour](https://github.com/NixOS/nixpkgs/blob/a2cef3dfbf572d8fd080557a665f948e7f2c2114/nixos/modules/security/acme/default.nix#L383-L391) here. Something is up with your domain or ACME configuration which is causing this. If you share the rest of the log we may be able to help :slightly_smiling_face:
