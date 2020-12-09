From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: License of package versus license of source/project and propagation of licenses
Date: Wed, 09 Dec 2020 18:26:18 +0000
Message-ID: <106471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106471
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In the `meta.license` of a package we typically state the licenses that apply to the source, not the licenses that apply to the built project.

**Additional context**
The actual licenses that apply to the built package can be different. Exactly which apply is difficult to say as it depends entirely on the licenses of the source, as well as other (native) build inputs. This makes it impossible to reason about at evaluation time and near impossible by inspecting build artifacts.

Even so, it is possible to take a cautious approach by propagating licenses. This allows for example organizations to block software that *may* be GPL-licensed.

In my opinion `meta.licenses` as we have now should be part of the `src` derivation, and `meta.license` of a package should be taken from there by default. Additionally, I think we could have a `config.meta.propagateLicenses` to propagate licenses of all build inputs. I think there could be an additional switch for native build inputs.

I imagine this could need an RFC.

**Notify maintainers**
Note I have no need for this myself and merely wrote this because it again [came up on IRC](https://logs.nix.samueldr.com/nixos/2020-12-09#4344676;).

**Related issues**
- default value for packages that have no license https://github.com/NixOS/nixpkgs/issues/43231
- building of `unfreeRedistributable` packages https://github.com/NixOS/nixpkgs/issues/83884

**Considerations**
- propagating licenses may impact evaluation severely
- not propagating licenses of build tools will encourage the users of this feature to fix separation of native versus non-native inputs which is also good for cross-compilation

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106471
