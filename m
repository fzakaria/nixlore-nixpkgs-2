From: "ezracelli" <ezracelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `autoPatchelfHook`: `RPATH` ordering is non-deterministic
Date: Thu, 16 Mar 2023 03:27:06 +0000
Message-ID: <221373.c1471239562@nixpkgs.nixlore.dev>
In-Reply-To: <221373@nixpkgs.nixlore.dev>
References: <221373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221373#issuecomment-1471239562
X-GitHub-Login: ezracelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So! In my case, `libgio` was not a direct dependency. However, it was both a dependency of an in-tree dependency _and_ an out-of-tree dependency.

```
/nix/store
├ $out
│   ├ bin
│   │   └ $bin => librsvg-2.so.2, $lib
│   └ lib
│       ├ $lib => libgio-2.0.so.0
│       └ libgio-2.0.so.0
├ glib-2.74.3
│   └ lib
│       └ libgio-2.0.so.0
└ librsvg-2.55.1
    └ lib
        └ librsvg-2.so.2 => libgio-2.0.so.0
```

* _Without_ `autoPatchelfHook`, the `RPATH` was set to only `$SOURCE/../lib` &mdash; so `libgio-2.0.so.0` resolved to the in-tree version
* _With_ `autoPatchelfHook`, the `RPATH` was indeed set properly (to `$out/libs:/nix/store/...-librsvg-2.55.1/lib:/nix/store/...-glib-2.74.3/lib`) &mdash; but `libgio-2.0.so.0` resolved to the Nix store version

It seems like `librsvg-2.so.2` comes before `$lib` in `$bin`'s `.dynamic` section, so that's seemingly why the resolution is happening the way it is (its dependency tree seemingly gets resolved first). Adding `libgio-2.0.so.0` to `$bin`'s `.dynamic` section with `patchelf --add-needed` manually forced that resolution to the in-tree version at runtime.

Man, I learned a lot about ELFs today. Also, dynamically linked binaries are pretty cursed.

Regardless, gonna close this since it's not an issue with `autoPatchelfHook`. Sorry for the noise!
