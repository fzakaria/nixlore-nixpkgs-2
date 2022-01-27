From: "cgwalters" <cgwalters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Thu, 27 Jan 2022 15:11:08 +0000
Message-ID: <156858.c1023313262@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1023313262
X-GitHub-Login: cgwalters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Former polkit upstream here)

The security issue at hand was about the `pkexec` binary, which is a distinct thing from polkit overall.  Several threads I've seen talked about splitting *that* off into something that may be explicitly requested/depended-on which I think makes more sense.  The blast radius from that should be much smaller.

(Yes, the polkit daemon did have a [CVE last year](https://access.redhat.com/security/cve/cve-2021-3560), so disabling it entirely will reduce attack surface too, but it also has a *much* larger impact on things.  And further, splitting off `pkexec` still helps people who *do* want polkitd but don't need pkexec)
