From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piper: 0.5.1 -> 0.7
Date: Sun, 21 Aug 2022 16:48:23 +0000
Message-ID: <187758.c1221581514@nixpkgs.nixlore.dev>
In-Reply-To: <187758@nixpkgs.nixlore.dev>
References: <187758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187758#issuecomment-1221581514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 0.6 diff above fails without ratbagd with:
> 
> ```
> Program ratbagd found: NO
> 
> meson.build:20:4: ERROR: Program 'ratbagd' not found or not executable
> ```

Hmm, looks like https://github.com/libratbag/piper/commit/ceaf4f8a878b0fdb11191eb70a60cc619727c68c switched the `required` kwarg to `true` in `find_program('ratbagd')`, which makes no sense when they are later checking `ratbagd.found()`.


> ```
> Configuring piper.gresource.xml with command
> 
> data/meson.build:60:0: ERROR: Could not execute command "/build/source/data/generate-piper-gresource.xml.py /build/source/data/piper.gresource.xml.in /build/source/build/data/piper.gresource.xml /build/source/data/svgs".
> ```

That means you need to add

```
postPatch = ''
  patchShebangs /data/generate-piper-gresource.xml.py
'';
```

and `python3` to `nativeBuildInputs` since the build sandbox does not have `/usr/bin/env`:

https://github.com/libratbag/piper/blob/dcec480417c601fcf9c684b2af4552e889eed8dd/data/generate-piper-gresource.xml.py#L1

> Do we want to disable `enable_runtime_dependency_checks` and possibly `enable_tests` in [meson.build](https://github.com/libratbag/piper/blob/7f9834cc5901f790a596bae61e3eb81e63d7c2bd/meson.build)?

Yeah, probably.
