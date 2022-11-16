From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure building pkgsCross.aarch64-android-prebuilt.bash
Date: Wed, 16 Nov 2022 13:51:16 +0000
Message-ID: <147084.c1317055818@nixpkgs.nixlore.dev>
In-Reply-To: <147084@nixpkgs.nixlore.dev>
References: <147084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147084#issuecomment-1317055818
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first I thought this was fixed by #192630.  The issue being fixed there is the same incompatible `getcwd` declaration as is described here.  The fix there is a bit different.  However, then I noticed this is about aarch64-android-prebuilt.bash and that package still fails to build - but with a different error:

```
error: infinite recursion encountered

       at /home/exarkun/Work/PrivateStorage/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:295:14:

          294|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          295|       inherit stdenv;
             |              ^
          296|
```

So I don't know if #192630 really fixed the *specific* build error described here or not.
