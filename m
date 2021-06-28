From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bmake: 20210420 -> 20210621
Date: Mon, 28 Jun 2021 21:38:26 +0000
Message-ID: <128118.c870062500@nixpkgs.nixlore.dev>
In-Reply-To: <128118@nixpkgs.nixlore.dev>
References: <128118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128118#issuecomment-870062500
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah.. because I'm building without the sandbox on darwin, it's detecting the existence of `/bin/ksh` and enabling the `shell-ksh` test.

Sure enough adding

```
  substituteInPlace unit-tests/opt-chdir.exp --replace "File name" "Filename"
  '' + lib.optionalString stdenv.isDarwin ''
    substituteInPlace unit-tests/Makefile --replace 'shell-ksh' '#shell-ksh'
  '';
```

to `postPatch` fixes it.
