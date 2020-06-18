From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardened profile may be setting unsuitable kernel parameters?
Date: Thu, 18 Jun 2020 03:07:34 +0000
Message-ID: <90704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90704
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
<https://github.com/NixOS/nixpkgs/blob/fbb76f6ace21d8f1a3956e6f329e404cad4f6136/nixos/modules/profiles/hardened.nix#L34-L39>
I don't know enough to say conclusively that this is a problem, but I see it said in <https://github.com/anthraxx/linux-hardened/issues/37> that the kernel parameters `slub_debug=P` and `page_poison=1`, which are set by the NixOS hardened profile, conflict with another parameter enabled by default by the `linux-hardened` patchset that we use as of #84522.  I see that the maintainer @anthraxx in general seems to oppose these options and in particular says that "vanilla page poisoning [...] collides with the page verify code of hardened", though I don't know which option specifically is "vanilla page poisoning" (I assume `page_poison=1`).

I've read the documentation on these parameters at <https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html>, but I don't see anything particularly enlightening about them, so I leave to more knowledgeable people whether this is a problem in the NixOS hardened profile.

**Notify maintainers**
@joachifm @emilazy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90704
