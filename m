From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Mon, 09 Aug 2021 12:37:36 +0000
Message-ID: <100861.c895187589@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-895187589
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed that launching `mathematica` (with a lowercase m) as opposed to `Mathematica` (with an uppercase M) seems to work fine:

```
$ Mathematica
Qt issued a fatal error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: linuxfb, minimal, offscreen, vnc, xcb.


Qt tried to load plugins from:
/nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
/nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64

Mathematica was installed in /nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica
/home/sean/.nix-profile/bin/Mathematica: line 142: 146413 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"

$ mathematica
sh: /bin/uname: No such file or directory
sh: /nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica/SystemFiles/Java/Linux-x86-64/bin/java: No such file or directory
```

I remember that I was using `Mathematica` (with an uppercase M) because `mathematica` (with a lowercase m) didn't exist at the time that I started using Mathematica on Nix, but if `mathematica` works fine then I guess this isn't that big a deal.
