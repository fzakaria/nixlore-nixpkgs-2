From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Struggling with packaging a Bazel project
Date: Tue, 22 Aug 2023 08:07:09 +0000
Message-ID: <250705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250705
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to package the latest version of mozc which uses the Bazel build system, but I'm struggling with this error:

```
> ERROR: /build/output/external/com_google_absl/absl/base/BUILD.bazel:53:11:
  Compiling absl/base/log_severity.cc [for tool] failed: The include path
  '/nix/store/4fdkhkbfwks8vjawgcnr364mw333kps9-libglvnd-1.6.0-dev/include'
  references a path outside of the execution root.
```

Anyone know how to solve this kind of issues?

### Steps to reproduce

This is the derivation I'm using:

```nix
{ bazel
, buildBazelPackage
, fetchFromGitHub
, pkg-config
, python3
, qt5
}:

buildBazelPackage {
  pname = "mozc";
  version = "2.29.5160.102";

  srcs = fetchFromGitHub {
    owner = "google";
    repo = "mozc";
    rev = "0cf3e926112300c61e632a9ab0915fcd6eaed003";
    hash = "sha256-FlNaF0E8UhgTGkQgckAN2mgYU3UroZkLZVeDZdTm/Jo=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    pkg-config
    python3
    qt5.wrapQtAppsHook
  ];

  buildInputs = [ qt5.qtbase ];

  preBuild = ''
    cd src
  '';

  inherit bazel;

  removeRulesCC = false;

  bazelFlags = [
    "--config"
    "oss_linux"
    "--compilation_mode"
    "opt"
  ];

  bazelTargets = [
    "server:mozc_server"
    "gui/tool:mozc_tool"
  ];

  fetchAttrs = {
    sha256 = "sha256-wuWbP0C9JkZoOGyxe1y3RHWqHWG+WxYQouepA79j+0M=";
  };

  buildAttrs = {
    installPhase = ''
      runHook preInstall

      mkdir -p $out/usr/share/licenses/mozc
      cp ../LICENSE $out/usr/share/licenses/mozc/LICENSE
      cp data/installer/credits_en.html $out/usr/share/licenses/mozc/Submodules

      mkdir -p $out/usr/lib/mozc
      cp bazel-bin/server/mozc_server $out/usr/lib/mozc/mozc_server
      cp bazel-bin/gui/tool/mozc_tool $out/usr/lib/mozc/mozc_tool

      runHook postInstall
    '';

    preFixup = ''
      wrapQtApp $out/lib/mozc/mozc_tool
    '';
  };
}
```

## Technical details

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.11 (Tapir), 23.11.20230812.31a86dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/19baybfi9l7bgvpl2zbp6ivngmakc4h3-source`
```

## Notify maintainers

@abbradar @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250705
