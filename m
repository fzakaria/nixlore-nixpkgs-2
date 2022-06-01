From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wand: run tests
Date: Wed, 01 Jun 2022 08:28:54 +0000
Message-ID: <175677.c1143282006@nixpkgs.nixlore.dev>
In-Reply-To: <175677@nixpkgs.nixlore.dev>
References: <175677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175677#issuecomment-1143282006
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `aarch64-darwin`:
```
=================================== FAILURES ===================================
____________________________ test_encipher_decipher ____________________________

    def test_encipher_decipher():
        with Image(filename='rose:') as img:
            img.depth = 8  # Safety
            was = img.signature
            img.encipher(passphrase='secret')
            assert was != img.signature
            img.decipher(passphrase='secret')
>           assert was == img.signature
E           AssertionError: assert 'fb6fc68beb3b...508f77723cc52' == '5e83d69b350a...e673ed074375e'
E             - 5e83d69b350a3774ea853182093fbf80aa0f0b25613f919e85ee673ed074375e
E             + fb6fc68beb3b1001c5ebaa671c8ac8fddea06995027127765ff508f77723cc52

tests/image_methods_test.py:748: AssertionError
________________________________ test_depth_set ________________________________

fx_asset = local('/private/tmp/nix-build-python3.10-wand-0.6.7.drv-0/Wand-0.6.7/tests/assets')

    def test_depth_set(fx_asset):
        """Sets the image depth"""
        with Image(filename=str(fx_asset.join('mona-lisa.jpg'))) as img:
            img.depth = 16
>           assert img.depth == 16
E           AssertionError: assert 5082168976 == 16
E            +  where 5082168976 = <wand.image.Image: af53380 'JPEG' (402x599)>.depth

tests/image_properties_test.py:198: AssertionError
```
I might be able to investigate on the weekend.
