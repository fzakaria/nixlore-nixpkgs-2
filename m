From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulkan validation layer description no longer contains an absolute path to the layer shared object
Date: Fri, 10 Feb 2023 01:49:00 +0000
Message-ID: <215607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215607
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The validation layer shared object is no longer findable unless it's in the library search path (add it to `LD_LIBRARY_PATH` for a quick workaround).

The update included here: https://github.com/NixOS/nixpkgs/pull/206384 has made it so that this patch no longer does what it's intending to https://github.com/NixOS/nixpkgs/blob/afc982090e44bd307b5b5b424b5a500ec0853b2e/pkgs/development/tools/vulkan-validation-layers/default.nix#L40-L44

### Steps To Reproduce

- checkout nixpkgs before https://github.com/NixOS/nixpkgs/pull/206384
- `grep library_path $(nix-build --no-out-link -A vulkan-validation-layers)/share/vulkan/explicit_layer.d/VkLayer_khronos_validation.json`
- observe that an absolute path to `libVkLayer_khronos_validation.so` is printed

- repeat with a version after https://github.com/NixOS/nixpkgs/pull/206384 and observe that it's not longer absolute

### Notify maintainers

@PedroHLC 
@Ralith

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215607
