From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tworld2: init at 2.2.0
Date: Tue, 21 Dec 2021 19:47:37 +0000
Message-ID: <151575.c999049876@nixpkgs.nixlore.dev>
In-Reply-To: <151575@nixpkgs.nixlore.dev>
References: <151575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151575#issuecomment-999049876
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can simplify away all the `postConfigure`

Correction, the following should be set to fix the impure embedded build date:
```nix
  postConfigure = ''
    echo "#define COMPILE_TIME \"$(date -ud "@$SOURCE_DATE_EPOCH" '+%Y %b %e %T %Z')\"" > comptime.h
  '';
```
