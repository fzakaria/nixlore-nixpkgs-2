From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sat, 06 Jun 2020 14:35:07 +0000
Message-ID: <89408.c640070807@nixpkgs.nixlore.dev>
In-Reply-To: <89408@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#issuecomment-640070807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean

No. Maybe start like this:

```nix
{ stdenv
, ...
, ...
, features ? {
    urls = true;
    regex = true;
  }
}:
```

And then when setting `configureFlags`, you could use https://nixos.org/nixpkgs/manual/#function-library-lib.attrsets.mapAttrs .
