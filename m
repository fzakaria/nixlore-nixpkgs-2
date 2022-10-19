From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: AudioRelay
Date: Wed, 19 Oct 2022 22:13:48 +0000
Message-ID: <189814.c1284627495@nixpkgs.nixlore.dev>
In-Reply-To: <189814@nixpkgs.nixlore.dev>
References: <189814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189814#issuecomment-1284627495
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might take a look at this. I'm running AudioRelay on my NixOS machine now - but not yet in a derivation. It requires:

1. A new interpreter path
2. Libraries are dynamically loaded, it needs the following as links in its runtime libs folder:
```
${alsa-lib}/lib/libasound.so.2
${fontconfig}/lib/libfontconfig.so.1
${freetype}/lib/libfreetype.so.6
${libglvnd}/lib/libGL.so.1
${libpulseaudio}/lib/libpulse.so.0
${gcc}/lib/libstdc++.so.6
${libX11}/lib/libX11.so.6
${libXext}/lib/libXext.so.6
${libXi}/lib/libXi.so.6
${libXrender}/lib/libXrender.so.1
${libXtst}/lib/libXtst.so.6
${zlib}/lib/libz.so.1
```
3. LD_LIBRARY_PATH to be absolute and pointed to its runtime lib folder
4. UDP ports on the firewall - I have (59100, 59200, 59716)

I imagine there is a nicer way to get it to find the libraries, rather than creating links in its runtime folder and setting LD_LIBRARY_PATH... but it works for me that way!
