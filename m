From: "mahmoudajawad" <mahmoudajawad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: androidenv with option "composeAndroidPackages.cmdLineToolsVersion = "10.0-rc04""
Date: Sun, 13 Aug 2023 04:43:53 +0000
Message-ID: <247436.c1676224584@nixpkgs.nixlore.dev>
In-Reply-To: <247436@nixpkgs.nixlore.dev>
References: <247436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247436#issuecomment-1676224584
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hadilq as for #248440, running it with beta commandline tools is giving:
```
error: builder for '/nix/store/vs324s01vsa6yqcvi0kmyny869iq3rmw-androidsdk.drv' failed with exit code 1;
       last 10 log lines:
       >           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
       >           PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
       >           PosixPath('/nix/store/fph1fsvaji6q5laynrd4rvhmnfrb8gr3-strip.sh/lib'),
       >           PosixPath('/nix/store/ygi2qf01dyx5015lqlqshrdh9gqijkxa-gcc-wrapper-12.3.0/lib'),
       >           PosixPath('/nix/store/h43yhgahcwif4vnlz3909wpchg1k8zml-binutils-wrapper-2.40/lib')],
       >  'paths': [PosixPath('.')],
       >  'recursive': True,
       >  'runtime_dependencies': []}
       > auto-patchelf: 0 dependencies could not be satisfied
       > find: '/nix/store/6swy4cwiilgp3ygpmw8l1f3dn8fz8s5z-androidsdk/libexec/android-sdk/cmdline-tools/10.0-rc04/bin': No such file or directory
       For full logs, run 'nix log /nix/store/vs324s01vsa6yqcvi0kmyny869iq3rmw-androidsdk.drv'.
error: 1 dependencies of derivation '/nix/store/6ard5xi6ksksq6nwrflbjmfyw84k04cv-nix-shell-env.drv' failed to build
```

However, it works with v9.0.

So, in short:
PR #248435 works with all commandline tools.
PR #248440 works with released commandline tools
