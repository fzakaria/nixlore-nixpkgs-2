From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Mon, 25 Jan 2021 20:25:55 +0000
Message-ID: <108204.c767091243@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-767091243
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien 

> If I'm not mistaken, firejail picks up a generic (permissive) profile by default.

Fortunately you seem to be mistaken. Testing this out with libreoffice, firejail does the right thing by reading the upstream profiles:

```console
$ libreoffice
Reading profile /nix/store/1ry4v2vnyli2gpi5h0cx2sm8bmjji4yv-firejail-0.9.62/etc/firejail/soffice.profile
Reading profile /nix/store/1ry4v2vnyli2gpi5h0cx2sm8bmjji4yv-firejail-0.9.62/etc/firejail/libreoffice.profile
Reading profile /nix/store/1ry4v2vnyli2gpi5h0cx2sm8bmjji4yv-firejail-0.9.62/etc/firejail/libreoffice.local
...
```

> Adding profiles in ~/config/firejail does not really help as it only registers new profiles which are not used by default.
> My use case for additional options is to use --private=/some/dir so that some proprietary programs I must run cannot see my home directory.

I'm not completely familiar with how firejail's profile precedence works, but local overrides are supposed to override the default profiles. If they do not that is a bug in the nix implementation which it would be better to fix if possible rather than create configuration options to work around it. My best understanding is that local overrides currently do work: https://github.com/NixOS/nixpkgs/pull/83515.
