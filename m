From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_17: enable on x86_64-darwin
Date: Thu, 04 Nov 2021 20:36:08 +0000
Message-ID: <144644.c961398094@nixpkgs.nixlore.dev>
In-Reply-To: <144644@nixpkgs.nixlore.dev>
References: <144644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144644#issuecomment-961398094
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also this:

```
  # go_1_17 has go module changes which may not be portable
  # across different go versions and/or platforms,
  # it also requires >=10.13 stdenv on darwin which
  # is not currently available for x86_64-darwin
  #
  # do not uncomment this without approval from the go CODEOWNERS
  #buildGo117Module = callPackage ../development/go-modules/generic {
  #  go = buildPackages.go_1_17;
  #};

  buildGoModule = buildGo116Module;
```

Not sure if those non-portable go module changes is something that needs to be addressed.
