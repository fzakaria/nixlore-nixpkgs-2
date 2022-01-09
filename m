From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Sun, 09 Jan 2022 06:39:48 +0000
Message-ID: <153441.c1008240110@nixpkgs.nixlore.dev>
In-Reply-To: <153441@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#issuecomment-1008240110
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 it's more like the `dyld` is dependent on the operating system. And an update to it can introduce slight changes to `dyld`, as in wanting `arm64e` isntead of `arm64` now.

It appears as:
- early versions of BigSur were ok with arm64 only
- early version of Monterey were ok with arm64e only
- late versions of BigSur, didn't like arm64 only anymore, but didn't like arm64e only either, they seem to be ok with a fat library containing arm64 and arm64e though (the codepaths for fat and non-fat libraries in dyld are different).

So I've opted to just go for all possible architectures to cover all our bases here.
