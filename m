From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: fix darwin build
Date: Fri, 02 Sep 2022 12:38:36 +0000
Message-ID: <189446.c1235453145@nixpkgs.nixlore.dev>
In-Reply-To: <189446@nixpkgs.nixlore.dev>
References: <189446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189446#issuecomment-1235453145
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Unfortunately `vapoursynth-editor` has its own issues to solve. (that I'd rather deal with in a separate PR) I tried the basic script from vapoursynth documentation using `nix-shell -I nixpkgs=. -p vapoursynth -p ffms` and a trivial script, but get:
```
$ vspipe -c y4m foo.vpy - > /tmp/res
Script evaluation failed:
Python exception: No attribute with the name ffms2 exists. Did you mistype a plugin namespace?

Traceback (most recent call last):
  File "src/cython/vapoursynth.pyx", line 2890, in vapoursynth._vpy_evaluate
  File "src/cython/vapoursynth.pyx", line 2891, in vapoursynth._vpy_evaluate
  File "foo.vpy", line 2, in <module>
    video = core.ffms2.Source(source='sample.mkv')
  File "src/cython/vapoursynth.pyx", line 2438, in vapoursynth._CoreProxy.__getattr__
  File "src/cython/vapoursynth.pyx", line 2280, in vapoursynth.Core.__getattr__
AttributeError: No attribute with the name ffms2 exists. Did you mistype a plugin namespace?
```
Am I trying something silly?
