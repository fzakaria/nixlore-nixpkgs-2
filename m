From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmakeFlags cannot parse spaces
Date: Tue, 23 Feb 2021 11:59:44 +0000
Message-ID: <114044.c784150601@nixpkgs.nixlore.dev>
In-Reply-To: <114044@nixpkgs.nixlore.dev>
References: <114044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114044#issuecomment-784150601
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/issues/112054

I would just recommend:

```nix
preConfigure = ''
  cmakeFlagsArray+=(
    "-DFoo=\"foo bar\""
  )
'';
```
