From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 18 Apr 2022 17:15:07 +0000
Message-ID: <141883.c1101578189@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1101578189
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao thx : )

im curious how 8b2eed21b7ecdb8f788810f21ea927c0cabea8c5 works ...

iirc, my goal was to make the qt libs usable in cmake projects
by adding the line
```
  INTERFACE_LINK_DIRECTORIES "\${_((QT_MODULE_NAME))_NIX_OUT}/lib"
```
before the line
```
  INTERFACE_INCLUDE_DIRECTORIES ...
```
in the generated `*.cmake` files
otherwise cmake would say "package found but files are missing"

so, in my remote diagnosis, your version should break the tdesktop build, but apparently it works?

maybe this was fixed between qt 6.2 and 6.3
how do your generated `*.cmake` files look when you `grep -C10` for `INTERFACE_INCLUDE_DIRECTORIES`?
