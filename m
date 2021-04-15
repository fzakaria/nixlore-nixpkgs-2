From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tts: 0.0.9 -> 0.0.11
Date: Thu, 15 Apr 2021 01:44:53 +0000
Message-ID: <119501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/119496
https://github.com/coqui-ai/TTS/releases/tag/v0.0.10
https://github.com/coqui-ai/TTS/releases/tag/v0.0.11

requirements.txt diff
```diff
8a9,10
> pypinyin
> jieba
17c19
< pyworld
---
> # pyworld
23c25
< umap-learn
---
> umap-learn==0.4.6
```
- We have umap-learn==0.5.0, not sure if that causes issues
- We don't have `pypinyin` <s>nor `jieba`</s> packaged, it is used in the chinese/mandarin phonemizer: https://github.com/coqui-ai/TTS/search?q=pypinyin

**Untested**

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119501
base-commit: 9eee6b3daf405790bc2abe6ae9a03582cc310f61
