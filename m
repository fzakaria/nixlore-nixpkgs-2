From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.psutil` is causing segfaults on darwin
Date: Sun, 21 Nov 2021 04:12:23 +0000
Message-ID: <146760.c974752579@nixpkgs.nixlore.dev>
In-Reply-To: <146760@nixpkgs.nixlore.dev>
References: <146760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146760#issuecomment-974752579
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at this when it was mentioned on matrix. From what I can tell the crash occurs as soon as psutil tries to interact with CoreFoundation types returned from querying the system. I did some printf style debugging by adding calls to `CFShow`, and all I could get was a crash.

I suspect it's related to mixing and matching system CoreFoundation with swift-corefoundation built from source. I haven't gotten to the bottom of the issue yet, but if psutil is explicitly linked with system CoreFoundation[1], then it seems to work.
```
❯ nix shell  --impure --ignore-environment \
  --expr 'let pkgs = import ./. {}; in
    pkgs.python3.withPackages (ps: [ ps.psutil ])' \
  -c python3 -c "import psutil;  print(psutil.disk_io_counters())"
zsh: segmentation fault  nix shell --impure --ignore-environment --expr  -c python3 -c
```
```
❯ nix shell  --impure --ignore-environment \
  --expr 'let pkgs = import ./. {}; in
    pkgs.python3.withPackages (ps: [ (ps.psutil.overrideAttrs (o: { buildInputs = o.buildInputs ++ [ pkgs.darwin.apple_sdk.frameworks.CoreFoundation ]; })) ])' \
  -c python3 -c "import psutil;  print(psutil.disk_io_counters())"
sdiskio(read_count=106957535, write_count=67988818, read_bytes=980611539968, write_bytes=938397880320, read_time=134130953, write_time=485462107)
```
---
[1] In the nix expression for using system CoreFoundation, there's a [hook](https://github.com/NixOS/nixpkgs/blob/d7845680a52e8bbb16f75409f0aa3b242258e909/pkgs/os-specific/darwin/apple-sdk/cf-setup-hook.sh#L6) that forces the the linker to use system corefoundation.

`otool -L` comparison
Without:
```
❯ otool -L /nix/store/sg1d6cs4kswr8cjsasfhcbjmhi6gz2g1-python3.9-psutil-5.8.0/lib/python3.9/site-packages/psutil/_psutil_osx.cpython-39-darwin.so
/nix/store/sg1d6cs4kswr8cjsasfhcbjmhi6gz2g1-python3.9-psutil-5.8.0/lib/python3.9/site-packages/psutil/_psutil_osx.cpython-39-darwin.so:
	@rpath/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1454.90.0)
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
With
```
❯ otool -L /nix/store/vgkssvaraqy3j8pzmdyk9s4hfpy1bs69-python3.9-psutil-5.8.0/lib/python3.9/site-packages/psutil/_psutil_osx.cpython-39-darwin.so
/nix/store/vgkssvaraqy3j8pzmdyk9s4hfpy1bs69-python3.9-psutil-5.8.0/lib/python3.9/site-packages/psutil/_psutil_osx.cpython-39-darwin.so:
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1349.8.0)
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
