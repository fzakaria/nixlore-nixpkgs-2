From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove ufraw and the gimp plugin
Date: Mon, 11 Jan 2021 03:56:49 +0000
Message-ID: <108993.c757611697@nixpkgs.nixlore.dev>
In-Reply-To: <108993@nixpkgs.nixlore.dev>
References: <108993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108993#issuecomment-757611697
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this out, it fails to load several different RAW files (Canon, Nikon, Panasonic).

```
/nix/store/3mr77qcnyarp9439xz87jfx0v691f9i5-gimp-with-plugins-2.10.22/lib/gimp/2.0/plug-ins/nufraw-gimp: fatal error: Segmentation fault
```

Loading directly, outside of GIMP, also fails.

```
[nix-shell:~/Documents/]$ nufraw ~/Pictures/P1000252.RW2
Segmentation fault (core dumped)
```

GIMP will default to using `darktable` if that's installed (I had to comment it out temporarily in my `configuration.nix` to test `nufraw`), and `darktable` works flawlessly, so I wonder if it's even worth exposing `nufraw` as a GIMP plugin. I think RawTherapee will also be used by GIMP for RAW.
