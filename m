From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luastatus: use Lua 5.5
Date: Wed, 07 Oct 2026 15:17:43 +0000
Message-ID: <571359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571359
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007151743.WUu8Xm0yhE5YnRTGcj-iU_q-KKQ0XrgEDlnNXK-SYSM@z>

Select Lua 5.5 instead of the generic Lua 5.2 compatibility input. luastatus 0.6.0 finds the interpreter through the generic `lua` pkg-config name, so no patch is needed; upstream master only adds the versioned 5.5 names ([6805f40](https://github.com/shdown/luastatus/commit/6805f409fe07d36c922c49983e59d5bd1a5fa355)).

Widget scripts move from 5.2 to 5.5 semantics: values pushed with `lua_pushnumber` (for example the alsa plugin's volume fields) become floats, so `'vol ' .. t.vol.cur` prints `65536.0`, and `unpack`/`loadstring` are gone.

Related to #570322.

Built on x86_64-linux. All seven shipped Lua plugins pass `luac -p`, and a timer widget plus the shipped `mem-usage-linux` plugin ran through the stdout barlib under Lua 5.5.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

PR description assisted by Claude Code (Claude Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571359
base-commit: 293752d184a9fd3fdf90801b64de96d924d60657
