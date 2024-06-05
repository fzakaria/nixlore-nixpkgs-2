From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Wed, 05 Jun 2024 21:24:49 +0000
Message-ID: <252310.c2150988403@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2150988403
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To check if the exclusion was still needed I added `pie` to `pkgsExtraHardening`. From what I can see the necessity of the exclusion was never revisited since its introduction a few years ago. I tried to build `pkgsExtraHardening.pkgsStatic.hello` on my aarch64 machine but I get the following error when building `expand-response-params`:

```
┃        > Running phase: unpackPhase
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > no configure script, doing nothing
┃        > Running phase: buildPhase
┃        > /nix/store/a2n6w5g0cs0lcppxlnm49bmb6v1hsfhf-binutils-2.41/bin/ld: cannot find Scrt1.o: No such file or directory
┃        > collect2: error: ld returned 1 exit status
```

I would have expected this to have been solved by #253760 (and the follow up updates of the bootstrap files).

At least the comment does not seem to be completely accurate anymore :sweat_smile:
