From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some applications installed via nix-env crashes outside nixos
Date: Tue, 07 Jul 2020 14:04:54 +0000
Message-ID: <92579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92579
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am not using nixos. I have installed some packages via nix-env :-
- emacs
- kitty
- alacritty
- Libreoffice
- blender

All the applications (except blender) show a Fontconfig error when launching.
```
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
```
**Emacs**
The application launches after showing the error shown above but I am not able to change the font of the text editor itself.
![Screenshot from 2020-07-07 19-06-10](https://user-images.githubusercontent.com/47824004/86789468-f4976500-c084-11ea-926d-836ce8207531.png)

Also the font seen on the dashboard is not the default font I use on the system.

**Libreoffice**
Similar error is seem but the application launches just like emacs. Since I don't have any documents with me as of now I can't test how the fonts would be rendered when openning the documents. Otherwise it seems to work fine.
![Screenshot from 2020-07-07 19-13-51](https://user-images.githubusercontent.com/47824004/86790414-06c5d300-c086-11ea-8fad-979fd643fc30.png)
(NOTE: The blender icon is the one installed from my distros repository.)

**Kitty**
Aside from the Fontconfig error another error is seen in case of this application and it fails to launch.
```
[189 19:15:42.964316] [glfw error 65542]: GLX: No GLXFBConfigs returned
[189 19:15:42.964338] [glfw error 65545]: GLX: Failed to find a suitable GLXFBConfig
[189 19:15:42.964353] Failed to create GLFW temp window! This usually happens because of old/broken OpenGL drivers. kitty requires working OpenGL 3.3 drivers.
```
**Alacritty**
Similar to kitty with the Fontconfig error but a slightly different error is shown and it fails to launch.
```
Alacritty encountered an unrecoverable error:

	Error creating GL context; Received multiple errors. Errors: `[OsError("Could not create EGL display object"), OsError("`glXQueryExtensionsString` found no glX extensions")]`
```**Blender**
It fails to launch with the following error
```
Read prefs: /home/me/.config/blender/2.83/config/userpref.blend
/build/blender-2.83.0/intern/ghost/intern/GHOST_WindowX11.cpp:206: X11 glXChooseVisual() failed, verify working openGL system!
initial window could not find the GLX extension
Writing: /tmp/blender.crash.txt
fish: “blender” terminated by signal SIGSEGV (Address boundary error)
```
This happened to me on both fedora (selinux disabled) and arch ( currently running arch ). I tried this in a virtual machine nixos these applications work fine when installed via nix-env.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.7-zen1-1-zen, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(me): `"home-manager, nixpkgs-20.09pre232692.7db146538e4"`
 - nixpkgs: `/home/me/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:nixpkgs
blender
kitty
alacritty
Libreoffice
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92579
