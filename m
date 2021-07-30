From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Fri, 30 Jul 2021 12:38:43 +0000
Message-ID: <120858.c889865158@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-889865158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was under the impression the optimized bytecode would be used then, but you need to opt-in on that.
> 
> Could you elaborate on how this "opt-in" works?

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#optimizations-optimizations

```nix
final: prev:
let
  opimizedPython = mypython: prev."${mypython}".override {
    enableOptimizations = true;
    reproducibleBuild = false;
    self = opimizedPython mypython;
    pythonAttr = mypython;
  };

  overridePython = mypython:
    if builtins.hasAttr "reproducibleBuild" prev."${mypython}".override.__functionArgs then
      opimizedPython mypython
    else
      prev."${mypython}";
in
{
  # python27 = overridePython "python27";
  # # python34 = overridePython "python34";
  # # python35 = overridePython "python35";
  # python36 = overridePython "python36";
  # python37 = overridePython "python37";
  # python38 = overridePython "python38";
  # python39 = overridePython "python39";
  # python310 = overridePython "python310";
}
```
