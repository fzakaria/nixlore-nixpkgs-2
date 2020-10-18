From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sun, 18 Oct 2020 02:28:58 +0000
Message-ID: <100861.c711107401@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-711107401
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the Qt version mismatch was due to the fact that I was adding the wrong library directory to `LD_LIBRARY_PATH`; Mathematica apparently ships with two distinct versions of `qt`.

Things may be getting a bit farther with:
```
$ LD_LIBRARY_PATH=/nix/store/qmjjvsygp3hcbwrw559fv3fh9idgmqns-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64:/nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/Links/MIMETools/LibraryResources/Linux-x86-64:$LD_LIBRARY_PATH nix run nixpkgs.mathematica -c Mathematica
/nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/Mathematica: symbol lookup error: /nix/store/fhqsi8l4q0q46vzsp6k4w4bxx3b9ypm9-fontconfig-2.13.92-lib/lib/libfontconfig.so.1: undefined symbol: FT_Done_MM_Var
```

This appears to be due to https://bugzilla.redhat.com/show_bug.cgi?id=1645237.
