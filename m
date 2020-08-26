From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: py-multihash requires base58 which no longer supports python2
Date: Wed, 26 Aug 2020 03:51:18 +0000
Message-ID: <95731.c680531985@nixpkgs.nixlore.dev>
In-Reply-To: <95731@nixpkgs.nixlore.dev>
References: <95731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95731#issuecomment-680531985
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    py-multihash = super.py-multihash.overridePythonAttrs (attrs: {
      postPatch = ''
        substituteInPlace setup.py --replace "'base58>=1.0.2,<2.0'," "'base58',"
      '';
    });
```
