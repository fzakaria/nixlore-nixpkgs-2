From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: use buildGoModule
Date: Thu, 07 Jul 2022 00:23:26 +0000
Message-ID: <176200.c1176882881@nixpkgs.nixlore.dev>
In-Reply-To: <176200@nixpkgs.nixlore.dev>
References: <176200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176200#issuecomment-1176882881
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a basic tests such as:
* simple execution (`git-town --help`)
* version ([see link](https://github.com/NixOS/nixpkgs/blob/master/doc/builders/testers.chapter.md#testversion-tester-testversion))

Another example:
```
  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/git-town --help
    $out/bin/git-town --version | grep "v${version}"
    runHook postInstallCheck
  '';
```
