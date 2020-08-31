From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tracy:_0.7_=E2=86=92_0.7.1?=
Date: Mon, 31 Aug 2020 21:13:52 +0000
Message-ID: <96416.c684043636@nixpkgs.nixlore.dev>
In-Reply-To: <96416@nixpkgs.nixlore.dev>
References: <96416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96416#issuecomment-684043636
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it works on macos if you add

```
  postFixup = lib.optionalString stdenv.isDarwin ''
    install_name_tool -change libcapstone.4.dylib ${capstone}/lib/libcapstone.4.dylib $out/bin/Tracy
  '';
```
