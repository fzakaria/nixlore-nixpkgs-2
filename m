From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Mon, 17 Oct 2022 03:46:53 +0000
Message-ID: <187791.c1280240452@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1280240452
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `ln -s -t $drivers/lib/ ${pkgs.vulkan-loader}/lib/lib*` to mesa's `postInstall` + these args (add intel if you need that):

```
        galliumDrivers = [ "zink" "radeonsi" "swrast" ];
```

Launch an app with `MESA_LOADER_DRIVER_OVERRIDE=zink` and it will try to run with zink.

![image](https://user-images.githubusercontent.com/782440/196084811-3068b27d-1603-4313-b9d1-a3981ea3f67f.png)

Adding links to the vulkan libs to mesa is not the right fix. I'm not sure what needs fixed to get zink to use the right search path.
