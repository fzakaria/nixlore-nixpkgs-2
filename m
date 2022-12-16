From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Fri, 16 Dec 2022 10:26:15 +0000
Message-ID: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using prismlauncher to launch Minecraft, OpenAL doesn't initialize correctly, leading to the game having no sound.

### Steps To Reproduce
  1. Install `prismlauncher` from nixpkgs.
  2. Start prismlauncher
  3. Login to minecraft account and create a new instance
  4. Launch the instance

### Expected behavior
OpenAL initializes, audio works in game.

### Additional context

Minecraft error message
```console
[05:18:38] [Render thread/ERROR]: Error starting SoundSystem. Turning off sounds & music
java.lang.IllegalStateException: Failed to open OpenAL device
	at dym.a(SourceFile:283) ~[minecraft-1.19.2-client.jar:?]
	at dym.a(SourceFile:153) ~[minecraft-1.19.2-client.jar:?]
	at fnw.h(SourceFile:113) ~[minecraft-1.19.2-client.jar:?]
	at fnw.a(SourceFile:103) ~[minecraft-1.19.2-client.jar:?]
	at fnz.a(SourceFile:112) ~[minecraft-1.19.2-client.jar:?]
	at fnz.a(SourceFile:38) ~[minecraft-1.19.2-client.jar:?]
	at air.a(SourceFile:13) ~[minecraft-1.19.2-client.jar:?]
	at java.util.concurrent.CompletableFuture$UniAccept.tryFire(CompletableFuture.java:718) ~[?:?]
	at java.util.concurrent.CompletableFuture$Completion.run(CompletableFuture.java:482) ~[?:?]
	at ais.a(SourceFile:69) ~[minecraft-1.19.2-client.jar:?]
	at ayz.execute(SourceFile:103) ~[minecraft-1.19.2-client.jar:?]
	at ais.a(SourceFile:68) ~[minecraft-1.19.2-client.jar:?]
	at java.util.concurrent.CompletableFuture$UniCompletion.claim(CompletableFuture.java:572) ~[?:?]
	at java.util.concurrent.CompletableFuture$UniAccept.tryFire(CompletableFuture.java:714) ~[?:?]
	at java.util.concurrent.CompletableFuture.postComplete(CompletableFuture.java:510) ~[?:?]
	at java.util.concurrent.CompletableFuture.postFire(CompletableFuture.java:614) ~[?:?]
	at java.util.concurrent.CompletableFuture$UniAccept.tryFire(CompletableFuture.java:726) ~[?:?]
	at java.util.concurrent.CompletableFuture$Completion.run(CompletableFuture.java:482) ~[?:?]
	at com.mojang.blaze3d.systems.RenderSystem.replayQueue(SourceFile:211) [minecraft-1.19.2-client.jar:?]
	at com.mojang.blaze3d.systems.RenderSystem.flipFrame(SourceFile:198) [minecraft-1.19.2-client.jar:?]
	at dzu.e(SourceFile:315) [minecraft-1.19.2-client.jar:?]
	at efu.f(SourceFile:1205) [minecraft-1.19.2-client.jar:?]
	at efu.e(SourceFile:768) [minecraft-1.19.2-client.jar:?]
	at net.minecraft.client.main.Main.a(SourceFile:244) [minecraft-1.19.2-client.jar:?]
	at net.minecraft.client.main.Main.main(SourceFile:51) [minecraft-1.19.2-client.jar:?]
	at org.prismlauncher.launcher.impl.StandardLauncher.launch(StandardLauncher.java:88) [NewLaunch.jar:?]
	at org.prismlauncher.EntryPoint.listen(EntryPoint.java:126) [NewLaunch.jar:?]
	at org.prismlauncher.EntryPoint.main(EntryPoint.java:71) [NewLaunch.jar:?]
```
OpenAL log (`ALSOFT_LOGLEVEL=3 ALSOFT_LOGFILE=/tmp/alsoft.log`)
```console
[ALSOFT] (II) Initializing library v1.21.1-2290817 master
[ALSOFT] (II) Supported backends: jack, pulse, alsa, oss, port, null, wave
[ALSOFT] (II) Loading config /etc/openal/alsoft.conf...
[ALSOFT] (II)  found 'drivers' = 'pulse'
[ALSOFT] (II) Loading config /run/current-system/sw/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /nix/var/nix/profiles/default/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /etc/profiles/per-user/lambdadog/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /home/lambdadog/.nix-profile/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /home/lambdadog/.config/kdedefaults/alsoft.conf...
[ALSOFT] (II) Loading config /nix/store/3xz31hkj2l06s3ay7xq0gcsw3f0yvr06-kxmlgui-5.95.0-bin/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /nix/store/10ra62np95pby2cqw2idpfnndbwqrizl-kio-5.95.0/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /nix/store/vq9w0ydqz53wbgn4isb6l5sw9mixhga4-kservice-5.95.0-bin/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /nix/store/kn958hng86iq0nmjk0ldpdpn7d64ihg8-baloo-5.95.0/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /nix/store/whscnmn5shjgy9f2cghsyh8lra604l1z-kdelibs4support-5.95.0/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /nix/store/7b14lcrnrwcw4qmvxr17wna8xrnp5mfk-plasma-workspace-5.25.0/etc/xdg/alsoft.conf...
[ALSOFT] (II) Loading config /home/lambdadog/.alsoftrc...
[ALSOFT] (II) Loading config /home/lambdadog/.config/alsoft.conf...
[ALSOFT] (II) Got binary: /nix/store/q7f1lbardp324n0dayiqnjddgzwwx374-openjdk-17.0.3+7/lib/openjdk/bin, java
[ALSOFT] (II) Loading config /nix/store/q7f1lbardp324n0dayiqnjddgzwwx374-openjdk-17.0.3+7/lib/openjdk/bin/alsoft.conf...
[ALSOFT] (II) Key disable-cpu-exts not found
[ALSOFT] (II) Vendor ID: ""
[ALSOFT] (II) Name: "Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz"
[ALSOFT] (II) Extensions: +SSE +SSE2 +SSE3 +SSE4.1
[ALSOFT] (II) Key rt-prio not found
[ALSOFT] (II) Key resampler not found
[ALSOFT] (II) Key trap-al-error not found
[ALSOFT] (II) Key trap-alc-error not found
[ALSOFT] (II) Key reverb/boost not found
[ALSOFT] (II) Found drivers = "pulse"
[ALSOFT] (WW) Failed to load libpulse.so.0
[ALSOFT] (WW) Failed to initialize backend "pulse"
[ALSOFT] (WW) No playback backend available!
[ALSOFT] (WW) No capture backend available!
[ALSOFT] (II) Key excludefx not found
[ALSOFT] (II) Key default-reverb not found
[ALSOFT] (WW) Error generated on device (nil), code 0xa004
[ALSOFT] (WW) Error generated on device (nil), code 0xa004
```
Of note, I've tried both with the [Native Libraries -> Use system installation of OpenAL] setting toggled and not.

### Notify maintainers
@Minion3665 @Scrumplex

### Metadata
```console
[lambdadog@taiga:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.11 (Raccoon), 22.11pre388062.f2537a505d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(lambdadog): `"nixpkgs-unstable"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206378
