From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make implications of `security.pam.yubico.enable` more obvious
Date: Mon, 28 Mar 2022 18:15:05 +0000
Message-ID: <166076.c1080983770@nixpkgs.nixlore.dev>
In-Reply-To: <166076@nixpkgs.nixlore.dev>
References: <166076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166076#issuecomment-1080983770
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this a bit more, deprecating the "global yubicoAuth" option will only scratch the surface. The following options are used as defaults within the `security.pam.services.<name>` module:
- `security.pam.p11.enable`
- `security.pam.u2f.enable`
- `security.pam.yubico.enable`
- `security.pam.usb.enable`
- `security.pam.enableOTPW`
- `services.fprintd.enable`
- `security.pam.oath.enable`
- (`security.pam.mount.enable`)

And while randomly using your fingerprint sensor is less likely than having your authentication token connected, enabling any of the above leads to (possibly) unwanted behaviour. I'm mostly concerned about the `sshd` pam service, but there might be other, less frequently used, services that could be affected. Note also, that `fprintd` is listed under `services` instead of `security`, which makes it even less obvious.

I know that there has at least been one attempt at rewriting the pam module and I'm not too eager to start another 😁

Any ideas on how to handle this?

Also: without `security.pam.yubico.control = "sufficient"` no problems should occur (wrt yubicoAuth)
