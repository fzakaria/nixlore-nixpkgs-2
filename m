From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Thu, 19 Aug 2021 21:14:23 +0000
Message-ID: <134215.c902251401@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-902251401
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error on my hydra instance (which builds staging), and I think it might be related to this:

```
 Below is the build log of derivation /nix/store/msyl133agbnr344j10kkm8jgvnkkiw7r-python3-3.9.6-env.drv. It was built on localhost.

Global symbol "$extraPrefix" requires explicit package name (did you forget to declare "my $extraPrefix"?) at /nix/store/bs52yich1glfdylis8pivsl5y0zzfjpp-builder.pl line 143.
Execution of /nix/store/bs52yich1glfdylis8pivsl5y0zzfjpp-builder.pl aborted due to compilation errors.
```

The $extraPrefix seems to be declared further down the file. I don't know much about perl, but I could imagine that being an issue here.

Reproduce with `nix-build -A systemdMinimal` (or something else that has python3 with packages in its closure, e.g. nss).
