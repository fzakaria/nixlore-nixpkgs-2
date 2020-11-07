From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Sat, 07 Nov 2020 01:36:01 +0000
Message-ID: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`google-chrome-dev` from `nixos-unstable` should have fledgling Ozone/wayland support. Users on other distros are having success. However, I am not. Looks like it might be a Nix-y thing:

```
❯ google-chrome-unstable --enable-features=UseOzonePlatform --ozone-platform=wayland

[18784:18920:1106/173417.587040:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[18784:18920:1106/173417.587480:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[18784:18920:1106/173417.587819:ERROR:object_proxy.cc(621)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[18896:18896:1106/173417.648845:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[19759:19759:1106/173417.918855:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[19828:19828:1106/173418.202469:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[19964:19964:1106/173418.464704:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.

```

and no window opens.

```
❯ nix --version                                                                           
nix (Nix) 2.4pre20201102_550e11f

❯ google-chrome-unstable --version                                                  
Google Chrome 88.0.4300.0 dev

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103049
