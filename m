From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Sun, 12 Dec 2021 09:38:42 +0000
Message-ID: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Even when vulkan is installed and working, opening chromium and going to chrome://gpu shows vulkan is disabled. Also chromium logs the following warning:
`
Warning: Couldn't open libvulkan.so.1
Info: Couldn't load Vulkan
    at LoadVulkan (../../third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp:135)
    at Initialize (../../third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp:139)
`
Running `vulkaninfo` confirms that vulkan is installed properly and working.

### Steps To Reproduce
1. confirm vulkan is installed and working with running `vulkaninfo`
2. open chromium and go to chrome://gpu check if vulkan is enabled or disabled.

### Expected behavior
vulakn is enabled in chrome://gpu

### Notify maintainers
@ncfavier 
@tnias 
@davidak 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(robert): `""`
 - channels(root): `"nixos-21.11.334139.1bd4bbd49be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: chromium
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150398
