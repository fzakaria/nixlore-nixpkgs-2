From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] navidromePlugins.audiomuseai: allow restricting HTTP hosts
Date: Sat, 12 Dec 2026 19:44:29 +0000
Message-ID: <601498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601498
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212194429.esn3tUgq3xNtZS-PHkbzMoRdUFJxhHKz9t-GmXZJ6wQ@z>

Add an optional `httpHosts` argument for deployments with a fixed AudioMuse API endpoint. A loopback deployment can narrow the plugin’s HTTP permission to `127.0.0.1`, while the default follows the upstream wildcard. Both builds produced byte-identical WASM, and the host list was the only difference between their manifests.
```nix
{
  services.navidrome.withPlugins = plugins: [
    (plugins.audiomuseai.override {
      httpHosts = [ "127.0.0.1" ];
    })
  ];
}
```
[AudioMuse-AI v12 manifest](https://github.com/NeptuneHub/AudioMuse-AI-NV-plugin/blob/v12/manifest.json)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Default and restricted WASI archives cross-built on x86_64-linux
  - [x] WASM and manifest comparison
  - [x] Navidrome `getSimilarSongs2` with the wildcard manifest (`127.0.0.1` and `127.0.0.2` allowed)
  - [x] Navidrome `getSimilarSongs2` with the restricted manifest (`127.0.0.1` allowed, `127.0.0.2` blocked)
  - [x] Documented `services.navidrome.withPlugins` example built with the restricted manifest
  - [x] Ran `nixpkgs-review` on this PR (`pkgsCross.wasi32.navidromePlugins.audiomuseai` on `x86_64-linux`). See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests` (`navidrome.tests.unwrapped` and `navidrome.tests.wrapped`).
  - [x] [NixOS tests] in [nixos/tests] (`nixosTests.navidrome`).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Assisted-by: OpenAI Codex (GPT-6.2-sol). The contributor selected the summary and supplied it for the description.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601498
base-commit: 7b78400c6db81c8e44cfb34c37d61bca9797406d
