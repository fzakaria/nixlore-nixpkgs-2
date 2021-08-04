From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Wed, 04 Aug 2021 17:08:16 +0000
Message-ID: <100861.c892825887@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-892825887
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Wulfsta @bgamari This seems to have cropped up again:
> 
> ```
> $ Mathematica
> Qt issued a fatal error: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: linuxfb, minimal, offscreen, vnc, xcb.
> 
> 
> Qt tried to load plugins from:
> /nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
> /nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64
> 
> Mathematica was installed in /nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica
> /home/sean/.nix-profile/bin/Mathematica: line 142: 90591 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
> 
> $ USE_WOLFRAM_LD_LIBRARY_PATH=1 Mathematica
> sh: /bin/uname: No such file or directory
> sh: /nix/store/a7inxprf8i26sncx6awdg53zv67k4h29-mathematica-12.3.1/libexec/Mathematica/SystemFiles/Java/Linux-x86-64/bin/java: No such file or directory
> ```
> 
> It does work correctly (as far as I can tell) when using `USE_WOLFRAM_LD_LIBRARY_PATH`. Everything was working fine for me up until a week or two again, tried updating Mathematica but still didn't work.
> 
> If it's helpful:
> 
> ```
> $ uname -a
> Linux srm-no-t570 5.10.52 #1-NixOS SMP Tue Jul 20 14:05:59 UTC 2021 x86_64 GNU/Linux
> 
> $ nixos-version
> 21.11pre305786.aaf9676fbb7 (Porcupine)
> 
> $ nix-env -q mathematica
> mathematica-12.3.1
> ```

Weird, I just updated a few days ago and didn’t experience this. Unfortunately, I also can’t check right now because my machine is booted into a different OS training a neural network. I’ll try to remember to look in a few days if nobody else gets to this by then.
