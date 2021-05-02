From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 02 May 2021 14:24:42 +0000
Message-ID: <121490.c830817540@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#issuecomment-830817540
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it should leave comments alone. A good example is these docs:

```

  /* Specialized `assertMsg` for checking if val is one of the elements
     of a list. Useful for checking enums.
    of a list. Useful for checking enums.
     Example:
       let sslLibrary = "libressl"
       in assertOneOf "sslLibrary" sslLibrary [ "openssl" "bearssl" ]
       => false
       stderr> trace: sslLibrary must be one of "openssl", "bearssl", but is: "libressl"
    Example:
    let sslLibrary = "libressl"
    in assertOneOf "sslLibrary" sslLibrary [ "openssl" "bearssl" ]
    => false
    stderr> trace: sslLibrary must be one of "openssl", "bearssl", but is: "libressl"
     Type:
       assertOneOf :: String -> ComparableVal -> List ComparableVal -> Bool
    Type:
    assertOneOf :: String -> ComparableVal -> List ComparableVal -> Bool
  */
```

the flattening here is unfortunate.
