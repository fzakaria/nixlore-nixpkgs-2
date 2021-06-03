From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Thu, 03 Jun 2021 00:23:33 +0000
Message-ID: <108598.c853467198@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-853467198
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you get error messages that Direct3D does not find a compatible device?

@timor I don't thinks so -- Direct3D is DirectX, and Dota2 is a Linux-native OpenGL / Vulkan game.

I get these with the `-vulkan` launch option enabled:

```
Starting app 570
>>> Adding process 241417 for game ID 570
GameAction [AppID 570, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/niklas/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/niklas/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 241419 != 241418, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/niklas/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 570, ActionID 1] : LaunchApp changed task to Completed with ""
>>> Adding process 241418 for game ID 570
ERROR: ld.so: object '/home/niklas/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 241420 for game ID 570
ERROR: ld.so: object '/home/niklas/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/niklas/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
```

However, those appear also with `-gl`, when Vulkan is disabled.

And this is a popup:

![image](https://user-images.githubusercontent.com/399535/120567556-62bde680-c412-11eb-807f-6bac0fdaa147.png)

> CreateSwapChain():
>
> The selected graphics queue does not support presenting a swapchain image.

(Like this https://github.com/ValveSoftware/Dota-2-Vulkan/issues/153)

---

With `-gl` (which is working), I later also get:

```
failed to dlopen "libtensorflow.so" error=libtensorflow.so: cannot open shared object file: No such file or directory
```

This isn't a problem according to Valve: https://github.com/ValveSoftware/Dota-2-Vulkan/issues/361
