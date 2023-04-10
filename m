From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: symbol lookup error for FT_Get_Transform on guix
Date: Mon, 10 Apr 2023 07:35:28 +0000
Message-ID: <225133.c1501503807@nixpkgs.nixlore.dev>
In-Reply-To: <225133@nixpkgs.nixlore.dev>
References: <225133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225133#issuecomment-1501503807
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that in your case `LD_DEBUG` shows that `libfreetype` is loaded from `/gnu/` prefix, not `/nix/`:

```
     15702:	symbol=FT_Get_Transform;  lookup in file=/nix/store/zfrb2m82kimmgdmjyr4q7n642immsws0-libXinerama-1.1.4/lib/libXinerama.so.1 [0]
     15702:	symbol=FT_Get_Transform;  lookup in file=/gnu/store/aiikc9rv0pcicgklvbfn8bni3rad7zb2-freetype-2.10.4/lib/libfreetype.so.6 [0]
```

You are mixing incompatible libraries. My guess is that it happens due to an environment variable, maybe `GDK_PIXBUF_MODULE_FILE`?

Have a look at `$ env | grep gnu` and try unsetting any variables with path to plugins to see ii it helps.

I suspect `$ GDK_PIXBUF_MODULE_FILE= qemu-system-x86_64` would be enough to run `qemu`.
