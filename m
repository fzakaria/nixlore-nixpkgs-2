From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxysql: fix build
Date: Fri, 22 Apr 2022 22:01:12 +0000
Message-ID: <169832.c1106922464@nixpkgs.nixlore.dev>
In-Reply-To: <169832@nixpkgs.nixlore.dev>
References: <169832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169832#issuecomment-1106922464
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this break the build on aarch64, because of #108305 (and #167726 not working).

So… `stdenv = if stdenv.targetPlatform.isx86_64 then gcc10Stdenv else stdenv`?
