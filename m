From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make implications of `security.pam.yubico.enable` more obvious
Date: Mon, 26 Jan 2026 17:03:59 +0000
Message-ID: <166076.c3800669763@nixpkgs.nixlore.dev>
In-Reply-To: <166076@nixpkgs.nixlore.dev>
References: <166076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166076#issuecomment-3800669763
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local-only PAM modules _should_ check if RHOST is set to something other than localhost and refuse to run in that case.

- [pam-fprintd](https://gitlab.freedesktop.org/libfprint/fprintd/-/blob/master/pam/pam_fprintd.c?ref_type=heads#L816-836)
- As far as I can tell, pam-u2f does not nor does yubico-pam (however, the latter is now deprecated).
- pam-usb has a `deny_remote` option which is enabled by default.
