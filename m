From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: disable output splitting
Date: Wed, 09 Sep 2020 14:17:24 +0000
Message-ID: <97534.c689593112@nixpkgs.nixlore.dev>
In-Reply-To: <97534@nixpkgs.nixlore.dev>
References: <97534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97534#issuecomment-689593112
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing at exiv2Config.cmake
```
59   │   INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
```

and `IMPORT_PREFIX` is `out`. 

I guess we have to `sed` this like in the `postFixup` before...

Anyways, I'll defer to @jtojnar since it's his patch.
