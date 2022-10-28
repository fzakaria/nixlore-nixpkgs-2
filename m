From: "Sintrastes" <Sintrastes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails to build gdal from source on WSL, nixpkgs 22.05
Date: Fri, 28 Oct 2022 21:21:34 +0000
Message-ID: <198161.c1295479097@nixpkgs.nixlore.dev>
In-Reply-To: <198161@nixpkgs.nixlore.dev>
References: <198161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198161#issuecomment-1295479097
X-GitHub-Login: Sintrastes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @risicle. I figured it must have been some sort of difference between context -- but I wasn't able to figure out where this was actually being called in nixpkgs.

I'd definitely like to contribute if possible -- but I'll look into an overlay as well.

After messing around with the `pythonPackages`, and disabling some of the tests, I was able to get my standalone version to compile -- and then, after adding some dependencies (e.x. jdk, ant) and some configure flags, I was able to get this mostly working with:

```nix
buildPhase = ''                                                                                                                                        
    make

    cd swig/java/
    make
    cd ../../
'';

installPhase = ''
    make install

    cd swig/java
    make install
    cd ../../
'';
```

The only issue I'm running into now is the following error:

```
RPATH of binary /nix/store/5gqniz0dic4cxm02bms1xabgc41cfq3k-gdal-java-3.4.2/lib/libgdalalljni.so contains a forbidden reference to /build/
```

I'll try again either using an overlay, or your suggested approach to contributing to nixpkgs, but I'm guessing I may need to use `patchelf` or something here to stop nix from complaining about this.

> Let's look at adding the java bindings if we can find a neat way of exposing them without pulling in java for every gdal user.

I'm not super familiar with how SWIG works, but do you think it would be possible to add a new derivation to `nixpkgs` called `gdal-java` which depends on `gdal`, and builds the java bindings? I messed around with this a little bit, but I'm not sure how feasible this would be, or if there's another approach we could use with nix.
