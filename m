From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vengi-tools: 0.0.14 -> 0.0.17 and related changes
Date: Tue, 01 Feb 2022 16:50:44 +0000
Message-ID: <156334.c1027055377@nixpkgs.nixlore.dev>
In-Reply-To: <156334@nixpkgs.nixlore.dev>
References: <156334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156334#issuecomment-1027055377
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > configure: error: CoreServices.h header file not found
> 
> weird... I did put it in buildInputs. I can't debug this further though. I don't have a mac.

Wild guess.
Maybe you need

```
  cmakeFlags = lib.optionals stdenv.isDarwin [
    "-DCORESERVICES_LIB=${CoreServices}"
  ];
```
or
```
  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin [
    "-framework CoreServices"
  ];
```

But tbh I don't understand it either.
