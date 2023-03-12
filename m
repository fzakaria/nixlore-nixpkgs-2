From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libliftoff Project version: 0.5.0-dev
Date: Sun, 12 Mar 2023 00:33:46 +0000
Message-ID: <219571.c1465058688@nixpkgs.nixlore.dev>
In-Reply-To: <219571@nixpkgs.nixlore.dev>
References: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571#issuecomment-1465058688
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy Still having trouble to start up the Hyprland on my pi4. I tried install seatd package and run sudo seatd in the tty terminal. After that I got another error, seem missing some sort of drivers for my set up?
> 
> Here is my log
> 
> https://github.com/Costabo1/Nixos/blob/main/aarch64_error_log
> 
> and when I try start sway, I got these errors:
> 
> costabo1@Nixos ~ $ sway Thu Mar 9 20:04:48 2023 00:00:10.024 [wlr] [backend/backend.c:217] Found 0 GPUs, cannot create backend 00:00:10.025 [wlr] [backend/backend.c:390] Failed to open any DRM device 00:00:10.039 [sway/server.c:73] Unable to create backend

I had a look at wlroots source code, and yes looks it cant find any drm devices

you can check devices 

```
ls -lah /dev/dri/by-path/*
```
