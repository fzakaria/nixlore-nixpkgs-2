From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 19:51:26 +0000
Message-ID: <148479.c987130233@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-987130233
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for looking into this, @jpotier!
> 
> With `fetchSubmodules` turned on the build got much farther, but now is failing on a linker error:
> 
> ```
> g++ -o plugin.so build/src/8vert.cpp.o build/src/ADSR.cpp.o build/src/Delay.cpp.o build/src/LFO.cpp.o build/src/Merge.cpp.o build/src/MidSide.cpp.o build/src/Mixer.cpp.o build/src/Mutes.cpp.o build/src/Noise.cpp.o build/src/Octave.cpp.o build/src/Pulses.cpp.o build/src/Quantizer.cpp.o build/src/Random.cpp.o build/src/SEQ3.cpp.o build/src/Scope.cpp.o build/src/SequentialSwitch.cpp.o build/src/Split.cpp.o build/src/Sum.cpp.o build/src/Unity.cpp.o build/src/VCA-1.cpp.o build/src/VCA.cpp.o build/src/VCF.cpp.o build/src/VCMixer.cpp.o build/src/VCO.cpp.o build/src/Viz.cpp.o build/src/WTLFO.cpp.o build/src/WTVCO.cpp.o build/src/plugin.cpp.o build/src/dr_wav.c.o -shared -L../.. -lRack -Wl,-rpath=/tmp/Rack2 -static-libstdc++ -static-libgcc
> /nix/store/lbxfixyw1yk099pjyaiy3xj5dl7kxm1g-binutils-2.35.2/bin/ld: cannot find -lRack
> ```

Hmm, it's breaking while building the Fundamental plugins pack. I'm not really able to tell why it's different for you than for me.

> My other concern is that because these submodules don't specify a commit hash to pull in, the source hashes will be "fragile" and will no longer be valid when new commits are made to any of them. (I suspect this is why they had been specified directly in the derivation for Rack v1 to begin with.)

I think you're right about this. What a chore! I'll be re-establishing separate git repos to pull the necessary dependencies, pinned.
