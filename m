From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: box64 with dynarec fails to run almost anything and without dynarec not much more
Date: Tue, 01 Apr 2025 10:35:52 +0000
Message-ID: <213197.c2768927732@nixpkgs.nixlore.dev>
In-Reply-To: <213197@nixpkgs.nixlore.dev>
References: <213197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213197#issuecomment-2768927732
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On 22.11, `box64` works well enough for me to play graphical games.
>
> ![image](https://user-images.githubusercontent.com/23431373/215291547-42a06f73-d800-4d1c-8ea1-c0a2ac773fd4.png)
>
> I think the problem might just be that you're running into limitations of `box64` itself. Some applications I wanted to run were just crashing on startup until the latest release.
>
> > doesn't print "Hello"
> > It seems I can't run hello with any combinations.
>
> I think this is a problem with how `box64` and `hello` do their text output. Try the following instead:
>
> BOX64_NOBANNER=0 BOX64_LOG=1 box64 <hello-x86_64>/bin/hello --version
>
> This should output some of `box64`'s logs to show that it's running, plus `hello`'s version information.

How did you manage to run that? I feel like I have a huge FHS environment and I still can't run `katawa-shoujo`. [Relevant config](https://github.com/Yeshey/nixOS-Config/blob/7d0b1da1530abcc34a8600218b85f07b07b41083/nixos/skyloft/box64.nix), and compiling [mybox64](https://github.com/Yeshey/nixOS-Config/blob/7d0b1da1530abcc34a8600218b85f07b07b41083/pkgs/box64.nix) to have box32 support.
```sh
# from x86_64 PC:
> nix copy --to ssh://root@<ip> /nix/store/kh4y40lsl86ng981hk5rj1z4g70b377b-katawa-shoujo-1.3.1/bin/katawa-shoujo
# in aarch64 oracle server
> /nix/store/kh4y40lsl86ng981hk5rj1z4g70b377b-katawa-shoujo-1.3.1/bin/katawa-shoujo
...logs...
```
[logs-katawa-shoujo.txt](https://github.com/user-attachments/files/19549015/logs-katawa-shoujo.txt)

I'm trying to [get it to run steam](https://github.com/ptitSeb/box64/issues/2478), it should now be able to with box32, but if I can't even get katawa-shoujo running, maybe I'm not cut out for this ahahah

(*EDIT*) okay, adding packages
```
    SDL sdl3 SDL2 sdlpop SDL_ttf SDL_net SDL_gpu SDL_gfx sdlookup SDL2_ttf SDL2_net SDL2_gfx SDL_sound SDL_sixel 
    SDL_mixer SDL_image SDL_Pango sdl-jstest SDL_compat SDL2_sound SDL2_mixer SDL2_image SDL2_Pango SDL_stretch 
    SDL_audiolib SDL2_mixer_2_0 SDL2_image_2_6 SDL2_image_2_0
```
made it run :v
