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

## Summary

```nix
services.navidrome.withPlugins = plugins: [
  (plugins.audiomuseai.override {
    httpHosts = [ "127.0.0.1" ];
  })
];
```

[HTTP | Navidrome plugin development](https://github.com/navidrome/navidrome/blob/eeaa0c27e88e769406432c7f77abd6b41fbcb536/plugins/README.md#http) · [AudioMuse-AI v12 manifest](https://github.com/NeptuneHub/AudioMuse-AI-NV-plugin/blob/v12/manifest.json)

## Evidence

```console
$ nix build --impure --no-link --print-out-paths --expr '
  let p = (import ./. { }).pkgsCross.wasi32.navidromePlugins.audiomuseai;
  in [ p (p.override { httpHosts = [ "127.0.0.1" ]; }) ]'
```

```json
{
  "defaultRequiredHosts": ["*"],
  "overrideRequiredHosts": ["127.0.0.1"],
  "wasmByteIdentical": true,
  "otherManifestFieldsIdentical": true
}
```

## Things done

- [x] Fits [CONTRIBUTING.md] and [pkgs/README.md].
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (WASI cross-build)
- Tested, as applicable:
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] Loaded in a running Navidrome instance.

Assisted-by: OpenAI Codex (GPT-6.2-sol)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601498
base-commit: 560a17fc53506853ba4e2992245576e77e4cb0d8
