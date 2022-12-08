From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding ability to set image architecture when creating OCI images using DockerTools
Date: Thu, 08 Dec 2022 22:28:42 +0000
Message-ID: <201902.c1343457743@nixpkgs.nixlore.dev>
In-Reply-To: <201902@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902#issuecomment-1343457743
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I already suspected that the aarch64-linux result was bogus. Ofborg doesn't want to get in the way when tests are missing.

Nothing's there:
```
$ nix-build --argstr system aarch64-linux -A nixosTests.docker-tools && echo ok
ok

```

Anyway, I was able to reproduce the x86 ofborg error earlier and fixed it locally. I expect ofborg to succeed any minute...
