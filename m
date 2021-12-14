From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2021-09 -> 2021-12
Date: Tue, 14 Dec 2021 21:02:20 +0000
Message-ID: <150757.c994005146@nixpkgs.nixlore.dev>
In-Reply-To: <150757@nixpkgs.nixlore.dev>
References: <150757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150757#issuecomment-994005146
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice! Unfortunately, when building `eclipse-scala-sdk` I get an error

```
error: value is a function while a set was expected

       at /home/rycee/.cache/nixpkgs-review/pr-150757/nixpkgs/pkgs/applications/editors/eclipse/default.nix:74:5:

           73|   eclipse-scala-sdk =
           74|     buildEclipse.override { jdk = jdk8; gtk = gtk2; } {
             |     ^
           75|       name = "eclipse-scala-sdk-4.7.0";
```

I guess this is since `buildEclipse` no longer uses `callPackage` 😕
