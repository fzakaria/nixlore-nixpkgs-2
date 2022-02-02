From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vengi-tools: 0.0.14 -> 0.0.17 and related changes
Date: Wed, 02 Feb 2022 07:35:26 +0000
Message-ID: <156334.c1027660482@nixpkgs.nixlore.dev>
In-Reply-To: <156334@nixpkgs.nixlore.dev>
References: <156334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156334#issuecomment-1027660482
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, `aarch64-darwin` succeeds and the failure for `x86_64-darwin` is different now:

```
In file included from /tmp/nix-build-vengi-tools-0.0.17.drv-0/source/src/modules/render/Axis.cpp:5:
/tmp/nix-build-vengi-tools-0.0.17.drv-0/source/src/modules/render/Axis.h:41:7: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
class Axis : public core::IComponent {
      ^
/tmp/nix-build-vengi-tools-0.0.17.drv-0/source/src/modules/render/Axis.cpp:16:7: note: in implicit destructor for 'render::Axis' first required here
Axis::Axis(bool flipZ) : _flipZ(flipZ) {
      ^
/tmp/nix-build-vengi-tools-0.0.17.drv-0/source/src/modules/render/Axis.h:41:7: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
class Axis : public core::IComponent {
      ^
```

I guess that's ... progress?

But still weird. It fails only on one architecture because it believes that the macOS version is too old? Is it possible that the CI servers for `x86_64-darwin` are running an old version?

Anyways, it says something about `-faligned-allocation`, maybe that helps? :shrug:
