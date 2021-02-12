From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Fri, 12 Feb 2021 01:30:36 +0000
Message-ID: <90152.c777908381@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-777908381
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ishan9299, I did a quick scan and your logs are more or less equals to mine.

I did some tests today, I did a rebuild from lightdm to gdm, was greeted by my black tty then isolated the graphical.target again, GDM appeared, I logged in and tested Ace Combat 7 from Steam, in this transition the game *worked fine* but I did get a bunch of erros in stdout/err from Steam related to my GPU.

Here is some screenshoot proof:

After switch:
![lightdm](https://user-images.githubusercontent.com/53131727/107719731-b071e000-6cb7-11eb-8c81-cfd160aeb5a1.png)

The game is running in the background with 30+ FPS the same with LightDM.

Steam init:

![steaminit](https://user-images.githubusercontent.com/53131727/107719789-c67fa080-6cb7-11eb-808c-27f8ba0110a0.png)


After reboot:

![reboot](https://user-images.githubusercontent.com/53131727/107719802-ce3f4500-6cb7-11eb-8f8d-d47b49ec26bb.png)

My theory is that there is something wrong with how GDM handles the GUI start, but I will still have to run some more tests.

Can you guys test it too?

Steps:

Switch to lightdm and do a clean reboot, after loging switch to GDM and DO NOT RESTART, test some game or try to activate the offload or check nvidia-smi AFTER that reboot and repeat the test step.

If after the switch from LightDM to GDM you get a tty screen, login in some empty tty and isolate the graphical.target with:

```
systemctl isolate graphical.target # Need root
```

I am on unstable at commit https://github.com/NixOS/nixpkgs/commit/5ff6700bb824a6d824fa021550a5596f6c3f64e7.

Also I am not sure if is okay to continue in this issue, since this is was Wayland versus NVIDIA problem, if everyone agrees we can continue on #98942 and I will close this one.

EDIT:

nvidiaon and whichgpu are aliases to:

```bash
nvidiaon='export __NV_PRIME_RENDER_OFFLOAD=1; export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0; export __GLX_VENDOR_LIBRARY_NAME=nvidia; export __VK_LAYER_NV_optimus=NVIDIA_only; glxinfo | grep vendor; echo OK!'

whichgpu='glxinfo | grep vendor'
```
