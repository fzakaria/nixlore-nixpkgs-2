From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccls can't find standard headers
Date: Tue, 15 Jun 2021 12:08:51 +0000
Message-ID: <126936.c861443847@nixpkgs.nixlore.dev>
In-Reply-To: <126936@nixpkgs.nixlore.dev>
References: <126936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126936#issuecomment-861443847
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more investigation into this issue:

The current version of ccls in the 21.05 tree reports the following version info and uses the following [resource dir](https://github.com/MaskRay/ccls/wiki/Install#clang-resource-directory):

```
$ ccls --version
ccls version 0.20210330
clang version 11.1.0

$ ls /nix/store/8ksw8lwn10vmiz5nzhmkpa6i7l05al68-clang-11.1.0/lib/clang/11.1.0
ls: cannot access '/nix/store/8ksw8lwn10vmiz5nzhmkpa6i7l05al68-clang-11.1.0/lib/clang/11.1.0': No such file or directory
```

In contrast this is what the ccls in the 20.09 tree reports:

```
$ ccls --version
ccls version 0.20190823.6
clang version 8.0.1 (tags/RELEASE_801/final)

$ ls /nix/store/xzjgfyaaiz6g2cw69f10xafjpyxfk86q-clang-wrapper-8.0.1/resource-root
include  lib
```

I'm absolutely not experienced with nix or this kind of issues, but this looks related to #126873 to me.
