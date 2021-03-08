From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 125.1 -> 126.1
Date: Mon, 08 Mar 2021 19:29:20 +0000
Message-ID: <115442.c793013708@nixpkgs.nixlore.dev>
In-Reply-To: <115442@nixpkgs.nixlore.dev>
References: <115442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115442#issuecomment-793013708
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashes for me:
```
[pbb@amalthea:~]$ nix build -f https://github.com/Mindavi/nixpkgs/archive/mindustry/126.1.tar.gz mindustry-wayland
[1/0/1 built] building mindustry-126.1 [1 built, 1 copied (76.3 MiB)]

[pbb@amalthea:~]$ result/bin/mindustry
[I] Initialized Discord rich presence.
[I] [Audio] Initialized SoLoud 202002 using MiniAudio at 44100hz / 2048 samples / 2 channels
[I] [GL] Version: OpenGL 3.0.0 / Intel Open Source Technology Center / Mesa DRI Intel(R) HD Graphics 4000 (IVB GT2)
[I] [GL] Max texture size: 16384
[I] [GL] Using OpenGL 2 context.
[I] [JAVA] Version: 15.0.1
java.lang.NullPointerException: Cannot invoke "arc.graphics.gl.FrameBuffer.dispose()" because "this.shadowBuffer" is null
	at mindustry.game.Schematics.lambda$new$1(Schematics.java:69)
	at arc.Events.lambda$fire$2(Events.java:30)
	at arc.struct.Seq.each(Seq.java:200)
	at arc.Events.fire(Events.java:30)
	at arc.Events.fire(Events.java:25)
	at mindustry.core.Renderer.dispose(Renderer.java:129)
	at arc.ApplicationCore.dispose(ApplicationCore.java:57)
	at arc.backend.sdl.SdlApplication.lambda$cleanup$13(SdlApplication.java:169)
	at arc.backend.sdl.SdlApplication.listen(SdlApplication.java:160)
	at arc.backend.sdl.SdlApplication.cleanup(SdlApplication.java:166)
	at arc.backend.sdl.SdlApplication.<init>(SdlApplication.java:48)
	at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:36)
[E] arc.util.ArcRuntimeException: java.lang.IllegalArgumentException: No glyph:  (59420)
	at arc.assets.AssetManager.handleTaskError(AssetManager.java:670)
	at arc.assets.AssetManager.update(AssetManager.java:442)
	at arc.assets.AssetManager.update(AssetManager.java:465)
	at mindustry.ClientLauncher.update(ClientLauncher.java:143)
	at arc.backend.sdl.SdlApplication.listen(SdlApplication.java:160)
	at arc.backend.sdl.SdlApplication.loop(SdlApplication.java:148)
	at arc.backend.sdl.SdlApplication.<init>(SdlApplication.java:44)
	at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:36)
Caused by: java.lang.IllegalArgumentException: No glyph:  (59420)
	at mindustry.ui.Fonts.getGlyph(Fonts.java:238)
	at mindustry.gen.Icon.load(Icon.java:676)
	at mindustry.core.UI.loadSync(UI.java:102)
	at arc.assets.AssetManager$2.loadSync(AssetManager.java:358)
	at arc.assets.AssetLoadingTask.handleAsyncLoader(AssetLoadingTask.java:125)
	at arc.assets.AssetLoadingTask.update(AssetLoadingTask.java:74)
	at arc.assets.AssetManager.updateTask(AssetManager.java:591)
	at arc.assets.AssetManager.update(AssetManager.java:440)
	... 6 more

[...]
[pbb@amalthea:~]$ 
```
(same with the X11 variant)
