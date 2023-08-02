From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python310Packages.django: migrate to django_4
Date: Wed, 02 Aug 2023 13:51:21 +0000
Message-ID: <245436.c1662252820@nixpkgs.nixlore.dev>
In-Reply-To: <245436@nixpkgs.nixlore.dev>
References: <245436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245436#issuecomment-1662252820
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default pattern to use django in nixpkgs is something like seen below, because it makes sure all reverse dependencies are also built against the relevant django version.

```nix
  python = python3.override {
    packageOverrides = self: super: {
      django = super.django_4;
    };
  };
```

I'm having a hard time recommending development against package versions we have in nixpkgs. We have no way to know of out-of-tree usage, and things will always only be tested against things we have in nixpkgs.

We can certainly mention that snippet in the release notes.
