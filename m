From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.xserver` naming is confusing
Date: Thu, 06 Aug 2020 16:06:37 +0000
Message-ID: <94799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94799
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the man page:

> The X Window System (X11) provides the basis of NixOS’ graphical user interface. It can be enabled as follows:
> ```nix
> services.xserver.enable = true;
> ```

From the default generated `configuration.nix`:

```nix
# Enable the X11 windowing system.
services.xserver.enable = true;
```

The file is also located in `nixos/modules/services/x11/xserver.nix`

**BUT**

I need to set `services.xserver.enable = true`, even though I use Gnome on Wayland **without any X11 running**. The name `xserver` and its relation to the X11 configuration is really misleading

**Additional context**

I was wondering why my GUI wasn't showing up until I found out that I must set `services.xserver.enable = true;`.

**Notify maintainers**

Didn't find any.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.03.2685.977000f149b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: `services.xserver`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94799
