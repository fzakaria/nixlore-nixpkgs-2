From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Fri, 04 Dec 2020 18:49:04 +0000
Message-ID: <105319.c738954506@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#issuecomment-738954506
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't done more than glance at these changes yet, but it seems likely it will at least partially, if not fully, address https://github.com/NixOS/nixpkgs/issues/95017. Locally I've been [using my own override](https://github.com/NixOS/nixpkgs/compare/master...austinbutler:pam-krb-fix) that does what appears to be similar to `security.pam.modules.krb5.enable` in this PR so that's great.

In that issue there's also the error `pam_ccreds: failed to open cached credentials "/var/cache/.security.db": No such file or directory`. I mention this because I don't know whether that error happens because in my case Kerberos wasn't set up for login auth, therefore it never succeeded and therefore nothing to cache, or whether something with the existing PAM/Kerberos setup in NixOS didn't create the file or doesn't allow PAM to create the file.
