From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 09:54:31 +0000
Message-ID: <95569.rc471091606@nixpkgs.nixlore.dev>
In-Reply-To: <95569.rc471090965@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.rc471090965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r471091606
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim b/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim
> @@ -0,0 +1,102 @@
> [...]
> +import strutils
> +
> +# Wrapper type as used by the wrapper-generation code as well in the actual wrapper.
> +
> +type
> +    SetVar* = object
> +        variable*: string
> +        value*: string

The way it is now you can have
```json
    "environment": {
        "set": [
            {
                "variable": "HELLO",
                "value": "foo"
            },
            {
                "variable": "HELLO",
                "value": "bar"
            }
        ]
    }
```
Thus, order will matter.

Am I correct you are suggesting you want the following?
```json
    "environment": {
        "set": [
            {
                "variable": "HELLO",
                "values": [ 
                    "foo",
                    "bar"
                ]
            }
        ]
    }
```
