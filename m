From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhall-json fails to build
Date: Thu, 07 Jan 2021 21:44:19 +0000
Message-ID: <108597.c756404153@nixpkgs.nixlore.dev>
In-Reply-To: <108597@nixpkgs.nixlore.dev>
References: <108597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108597#issuecomment-756404153
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cideM it looks really close, but I get a compiler error with your latest patch (building on NixOS on latest `haskell-updates` branch):

```
src/Data/ListLike/UTF8.hs:153:10: error:
    • Overlapping instances for IsString (UTF8 BSC.ByteString)
        arising from the superclasses of an instance declaration
      Matching instances:
        instance UTF8.UTF8Bytes string index => IsString (UTF8 string)
          -- Defined in ‘Data.String.UTF8’
        instance IsString (UTF8 BSC.ByteString)
          -- Defined at src/Data/ListLike/UTF8.hs:150:10
    • In the instance declaration for
        ‘StringLike (UTF8 BSC.ByteString)’
    |
153 | instance StringLike (UTF8 BS.ByteString) where
    |          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/ListLike/UTF8.hs:277:10: error:
    • Overlapping instances for IsString (UTF8 BSLC.ByteString)
        arising from the superclasses of an instance declaration
      Matching instances:
        instance UTF8.UTF8Bytes string index => IsString (UTF8 string)
          -- Defined in ‘Data.String.UTF8’
        instance IsString (UTF8 BSLC.ByteString)
          -- Defined at src/Data/ListLike/UTF8.hs:274:10
    • In the instance declaration for
        ‘StringLike (UTF8 BSLC.ByteString)’
    |
277 | instance StringLike (UTF8 BSL.ByteString) where
```

> I don't know if this is idiomatic but if it's okay one of us should turn it into a PR?

go for it! (I'm happy to do it too if you'd prefer)
