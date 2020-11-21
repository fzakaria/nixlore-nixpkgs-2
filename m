From: "moben" <moben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sat, 21 Nov 2020 17:33:27 +0000
Message-ID: <100655.c731609925@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-731609925
X-GitHub-Login: moben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak `/bin/bash`, `/bin/sh` and a lot of other things exist inside the FHS environment that steam runs in. The `No such file` errors are just what happens if `ld.so.cache` doesn't exist/contain the necessary libraries and you try to run the bash from the soldier runtime. See the linked draft PR.

@smcv Thanks a lot for your time and explanations. Here is a log of running `LD_DEBUG=files PRESSURE_VESSEL_VERBOSE=1 ./run xterm`:

https://gist.github.com/moben/54283ad25fe94fa111f535ce92b5709a

Ends again with ```bwrap: execvp /usr/lib/pressure-vessel/from-host/bin/pressure-vessel-adverb: No such file or directory```

Makes sense as that does not exist on the FHS host, but I think it's again some dynamic loader issue. (I'm running this in an FHS environment that is identical to the one steam itself is running in).

Interestingly, I managed to get two other errors in my own testing recently:
When running a game with soldier and Proton 5.13 from within steam I got the same error as above a while ago. I added bind mounts for `/*` to `/run/host/*`, as it seemed to try and use the dynamic loader from there for capture-libs?
This gets me a lot further: https://gist.github.com/moben/8f54dccc7e02658b756e0fc90b0abd67

capture-libs actually runs but complains that all the absolute paths inside the fake FHS point outside `/run/host`:
```x86_64-linux-gnu-capsule-capture-libs: warning: "/nix/store/jq7ikqkazzazydfgghia6n1zww1nnbiq-libglvnd-1.3.2/lib/libEGL.so.1.1.0" is not within prefix "/run/host"``` (and so on)

I actually almost get to run Spelunky 2 this way but of course all the drivers are missing...

I also tried to do some testing with the debugging tools mentioned on https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/tree/master/pressure-vessel#debugging but I always run into
```(pressure-vessel-wrap:590): pressure-vessel-CRITICAL **: export_contents_of_run: assertion `g_file_test ("/.flatpak-info", G_FILE_TEST_EXISTS)' failed```

btw, that check in https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/master/pressure-vessel/wrap.c#L312 looks backwards, or the comment above is wrong? It bails out if that does not exist but the comment says that it won't work in flatpak.

No new workarounds except mounting the FHS env also at `/run/host`. I think most of the current issues stem from the non-default mode that I seem to be getting into. Or is it supposed to use/expect the dynamic loader in `/run/host`?

I suspect pressure-vessel correctly detects that it's running i bwrap but this FHS environment isn't flatpak based and somewhere bwrap and flatpak are conflated.

I'll try investigating why the test xterm command fails while running pressure-vessel from within steam somewhat works.
