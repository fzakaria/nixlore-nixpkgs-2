From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plausible: add package option
Date: Tue, 18 Apr 2023 20:28:21 +0000
Message-ID: <226689.c1513756437@nixpkgs.nixlore.dev>
In-Reply-To: <226689@nixpkgs.nixlore.dev>
References: <226689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226689#issuecomment-1513756437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to deploy the fix at #220246 by referencing the nixpkgs channel directly from the service, but there was no option for that.

Can't you do this?
```
nixpkgs.overlays = [
  (self: super: {
    inherit (import <nixpkgs-unstable> { }) plausible;
  })
];
```
