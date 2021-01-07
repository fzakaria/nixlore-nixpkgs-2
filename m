From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libplacebo-2.72.2 fails to build due to glslang / path issue
Date: Thu, 07 Jan 2021 22:21:35 +0000
Message-ID: <108723.c756423214@nixpkgs.nixlore.dev>
In-Reply-To: <108723@nixpkgs.nixlore.dev>
References: <108723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108723#issuecomment-756423214
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because glslang bumped from 8.13 to 11.1, so the include path changes from:
```
/nix/store/jg092gfgx0qw7j17wg8m6dd0qyknrvhd-glslang-8.13.3743/include/SPIRV
```
to:
```
/nix/store/cf1xbgkmqm19888pcvk8l1bmg1m18vlw-glslang-11.1.0/include/glslang/SPIRV
```

Note: glslang/SPIRV includes also works on 8.13:
```
/nix/store/jg092gfgx0qw7j17wg8m6dd0qyknrvhd-glslang-8.13.3743/include/glslang/SPIRV
```
