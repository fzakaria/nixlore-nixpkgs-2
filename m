From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: make the build reproducible
Date: Tue, 27 Oct 2020 13:07:16 +0000
Message-ID: <101655.c717230282@nixpkgs.nixlore.dev>
In-Reply-To: <101655@nixpkgs.nixlore.dev>
References: <101655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101655#issuecomment-717230282
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when the build finally finished, nixpkgs-review spitted out a bunch of errors like this:
```
bash: /nix/store/ny7vshs45d5k193ql3b51dak0hjwwqc2-findutils-4.7.0/bin/find: Argument list too long
bash: /nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin/basename: Argument list too long
bash: /nix/store/4crjhnvd8yhk063r7pwxpw6kd8aq0rbv-gnugrep-3.5/bin/grep: Argument list too long
```
It looks like nixpkgs-review doesn't work if there are more than 1024 outputs being rebuilt.
