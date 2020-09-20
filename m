From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ufraw: libexiv2.so: undefined reference
Date: Sun, 20 Sep 2020 04:50:23 +0000
Message-ID: <97946.c695731177@nixpkgs.nixlore.dev>
In-Reply-To: <97946@nixpkgs.nixlore.dev>
References: <97946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97946#issuecomment-695731177
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using either `ufraw` or `nufraw`, I can get it to build just by bumping from `gcc6Stdenv` to `gcc9Stenv`, but it crashes when loading a Panasonic RW2 from the file chooser.

```
Thread 1 "nufraw" received signal SIGSEGV, Segmentation fault.
0x00007ffff7ad0adb in lfLens::operator=(lfLens const&) () from /nix/store/8ahbzf4xspn8xmmw0wmqbnyqvhgwnags-lensfun-0.3.95/lib/liblensfun.so.2
```

```
Thread 1 "ufraw" received signal SIGSEGV, Segmentation fault.
0x00007ffff7ad0adb in lfLens::operator=(lfLens const&) () from /nix/store/8ahbzf4xspn8xmmw0wmqbnyqvhgwnags-lensfun-0.3.95/lib/liblensfun.so.2
```

Found a thread where it seems the [same issue was reported for someone on Arch](https://sourceforge.net/p/nufraw/discussion/bugs/thread/f4a006a8ba/). I tried the same RW2 file from before with `nufraw` on an Arch computer and it doesn't crash, but the resulting image is just a single color. I then tried a Canon CR2 on Arch and that crashed `nufraw`.

At this point it seems `ufraw` is sort of on life support and I'm not sure what need it fills that other tools don't already. With GIMP it seems you can use Darktable for RAW, which works much better. So I'd be fine closing this issue and/or removing the `ufraw` package entirely.
