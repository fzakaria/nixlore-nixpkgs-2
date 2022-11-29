From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Tue, 29 Nov 2022 02:17:32 +0000
Message-ID: <201574.c1329987974@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1329987974
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize that cipd was a simple Go program, but I did notice that it was statically linked.

I've been retrieving it by parsing the depot_tools version metadata like so:

```dart
let
  depot_tools = fetchgit {
    url = "https://chromium.googlesource.com/chromium/tools/depot_tools.git";
    rev = "25cf78395cd77e11b13c1bd26124e0a586c19166";
    sha256 = "sha256-Qn0rqX2+wYpbyfwYzeaFsbsLvuGV6+S9GWrH3EqaHmU=";
  };
  cipd =
    let
      cipdVersion = builtins.readFile "${depot_tools}/cipd_client_version";
      cipdHashes = builtins.listToAttrs (
        map
          (line:
            let
              segments = builtins.split " +" line;
            in
            { name = builtins.head segments; value = lib.last segments; })
          (lib.filter (line: !(lib.hasPrefix "#" line || line == "")) (lib.splitString "\n" (builtins.readFile "${depot_tools}/cipd_client_version.digests")))
      );
      cipdPlatform =
        if stdenv.isDarwin then
          (if stdenv.isAarch64 then "mac-arm64" else "mac-amd64")
        else
          (if stdenv.isAarch64 then "linux-arm64" else "linux-amd64");
      cipdBinary = fetchurl {
        name = "cipd-${cipdPlatform}-${cipdVersion}-unwrapped";
        url = "https://chrome-infra-packages.appspot.com/client?platform=${cipdPlatform}&version=${cipdVersion}";
        sha256 = cipdHashes.${cipdPlatform};
      };
    in
    runCommandLocal "cipd-${cipdPlatform}-${cipdVersion}" { } "mkdir -p $out/bin; install -m 755 ${cipdBinary} $out/bin/cipd";
  gclient = writeShellScriptBin "gclient" ''
    ${python310.withPackages (py: with py; [ google-auth-httplib2 ])}/bin/python ${depot_tools}/gclient.py "$@"
  '';
in
# ...
```
