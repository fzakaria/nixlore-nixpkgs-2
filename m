From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Wed, 17 Jan 2024 19:37:31 +0000
Message-ID: <230289.c1896531111@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-1896531111
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is somewhat intentional. If I understand things correctly, libcamera:

* generates a keypair during build
* signs the `ipa_ipu3` module with the private key (there used to be other modules, such as `ipa_rpi`, not sure what happened to those)
* embeds the public key in the library
* throws away the private key

Then at run time, it runs modules with valid signatures 'embedded', while other modules are 'isolated'.

It sounds like the intent is that it should be possible to have additional signed modules, beyond those shipped with libcamera. However, because we throw away the key after building, this is not possible in the Nix case. We might want to double-check whether we want to make this possible.

For the current simple case, a reproducible alternative to achieve the same result would be to not check signatures, but instead embed a list of hashes of trusted modules in the library. Modules that match one of the embedded hashes can be trusted, and those hashes can be reproducible. This might be something to contribute upstream.

But perhaps first we should update libcamera in nixpkgs to a more recent version, i.e. #258094 and futher to 0.2.0
