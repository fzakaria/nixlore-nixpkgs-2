From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Post 20.09 cleanup
Date: Tue, 27 Oct 2020 19:53:53 +0000
Message-ID: <101863.c717498124@nixpkgs.nixlore.dev>
In-Reply-To: <101863@nixpkgs.nixlore.dev>
References: <101863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101863#issuecomment-717498124
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial impression is that we have something like:
```
  passthru = {
    isZen = false;
    isXen = false;
    isHardened = false;
    isLibre = false;
    kernelOlder = lib.versionOlder kernel.version;
    kernelAtLeast = lib.versionAtLeast kernel.version;
  };
```
and just override what is true in the various flavors
