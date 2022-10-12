From: "coderfromhere" <coderfromhere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Wed, 12 Oct 2022 11:00:59 +0000
Message-ID: <119444.c1275979391@nixpkgs.nixlore.dev>
In-Reply-To: <119444@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#issuecomment-1275979391
X-GitHub-Login: coderfromhere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenzleutgeb What's the proper way to use `gradleGen` with jdk overrides in the new interface? I.e. what would be the new solution for something like this:
```nix
{ jdk }:
{
  packageOverrides = p: {
    gradle = (p.gradleGen.override {
      java = p.${jdk};
    }).gradle_latest;
  };
}
```
