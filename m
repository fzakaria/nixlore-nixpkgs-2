From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] funkin: init at unstable-2021-04-02
Date: Wed, 21 Apr 2021 08:32:55 +0000
Message-ID: <116800.c823884686@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800#issuecomment-823884686
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hardwires Linux for now, haven't tried on Darwin yet.

I gave this a quick attempt. After the PRs that fix the haxe package itself and excluding all the Linux-specific runtime dependencies, running `haxelib run lime build mac -final` yields only this response:

```
Could not link to neko.
Could not link plugin to process (CFFILoader.h 269) - with neko
```

These messages apparently result from [hxcpp's cffi loader being unable to dlopen `neko` library](https://github.com/HaxeFoundation/hxcpp/blob/e23515d4acd43f3609e5ca49a8cebdad285db78d/include/hx/CFFINekoLoader.h#L23-L43). Haven't looked too far into this yet.
