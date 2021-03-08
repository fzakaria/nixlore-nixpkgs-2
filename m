From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 125.1 -> 126.1
Date: Mon, 08 Mar 2021 19:38:26 +0000
Message-ID: <115442.c793019903@nixpkgs.nixlore.dev>
In-Reply-To: <115442@nixpkgs.nixlore.dev>
References: <115442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115442#issuecomment-793019903
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I had that issue with 125.1, so I rebuilt it from master and that worked. It might be something flaky about mindustry or something like that.

On my system it seems to run fine.

Pretty sure I have seen that crash before (but not with the 126.1 build, at least not yet).

Edit: well, that was quick:

Crash log for 125.1
```
[nix-shell:~]$ mindustry
[I] Initialized Discord rich presence.
[I] [Audio] Initialized SoLoud 202002 using MiniAudio at 44100hz / 2048 samples / 2 channels
[I] [GL] Version: OpenGL 4.6.0 / Intel / Mesa Intel(R) HD Graphics 530 (SKL GT2)
[I] [GL] Max texture size: 16384
[I] [GL] Using OpenGL 2 context.
[I] [JAVA] Version: 15.0.1
java.lang.NullPointerException: Cannot invoke "arc.graphics.gl.FrameBuffer.dispose()" because "this.shadowBuffer" is null
        at mindustry.game.Schematics.lambda$new$1(Schematics.java:68)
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
```
Seems like I can trigger this by quickly shutting down the application during startup. I'm sure I've seen this crashiness preventing startup as well though.

I'm pretty positive this should be taken upstream, but not 100% sure. Maybe there's something with the dependencies?
