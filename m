From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openems: init at unstable-2020-02-15
Date: Sun, 27 Sep 2020 15:14:51 +0000
Message-ID: <95196.c699647947@nixpkgs.nixlore.dev>
In-Reply-To: <95196@nixpkgs.nixlore.dev>
References: <95196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95196#issuecomment-699647947
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried installing openEMS via nixpkgs master and then accessing via Octave. I have errors though.

```
octave> addpath("/home/luke/.nix-profile/share/openEMS/matlab")
octave> setup
setting up openEMS matlab/octave interface
error: 'isOctave' undefined near line 17 column 4
error: called from
    setup at line 17 column 1
```

Then working around that with this definition:

```
function retval = isOctave
  persistent cacheval;  % speeds up repeated calls

  if isempty (cacheval)
    cacheval = (exist ("OCTAVE_VERSION", "builtin") > 0);
  end

  retval = cacheval;
end
```

I still had this error:

```
octave> setup
setting up openEMS matlab/octave interface
compiling oct files
find: ‘/nix/store/1ciffw1l2vmaj45p362y5j6gfgzfs7ba-hdf5-1.10.6/include’: No such file or directory
h5readatt_octave.cc:3:10: fatal error: hdf5.h: No such file or directory
    3 | #include "hdf5.h"
      |          ^~~~~~~~
compilation terminated.
warning: mkoctfile: building exited with failure status
```

and indeed the nixpkgs derivation for hdf5 doesn't seem to install any include files.

Any tips to get up and running with openEMS on NixOS? (I'm a beginner trying OpenEMS and Octave for the first time.)
