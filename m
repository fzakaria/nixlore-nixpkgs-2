From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Mon, 03 Apr 2023 05:23:19 +0000
Message-ID: <224090.c1493683011@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1493683011
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I receive an error while trying to build for Android.

Error
```
✦ ❯ flutter run
The new artifact "libimobiledevice" was downloaded, but Flutter failed to update its stamp file, receiving the error "FileSystemException: Cannot open file, path =
'/nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped/bin/cache/libimobiledevice.stamp' (OS Error: Read-only file system, errno = 30)". Flutter can continue, but the artifact may be re-downloaded on subsequent invocations
until the problem is resolved.
The new artifact "usbmuxd" was downloaded, but Flutter failed to update its stamp file, receiving the error "FileSystemException: Cannot open file, path =
'/nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped/bin/cache/usbmuxd.stamp' (OS Error: Read-only file system, errno = 30)". Flutter can continue, but the artifact may be re-downloaded on subsequent invocations until the
problem is resolved.
Running "flutter pub get" in flutter_tools...
Resolving dependencies in ../../../../nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped/packages/flutter_tools... (1.6s)
  _fe_analyzer_shared 50.0.0 (58.0.0 available)
  analyzer 5.2.0 (5.10.0 available)
  archive 3.3.2 (3.3.6 available)
  args 2.3.1 (2.4.0 available)
  async 2.10.0 (2.11.0 available)
  built_value 8.4.2 (8.4.4 available)
  checked_yaml 2.0.1 (2.0.2 available)
  collection 1.17.0 (1.17.1 available)
  completion 1.0.0 (1.0.1 available)
  coverage 1.6.1 (1.6.3 available)
  dds 2.5.0 (2.7.7 available)
  dds_service_extensions 1.3.1 (1.3.3 available)
  devtools_shared 2.18.0 (2.22.2 available)
  dwds 16.0.2+1 (18.0.2 available)
  fixnum 1.0.1 (1.1.0 available)
  frontend_server_client 3.1.0 (3.2.0 available)
  html 0.15.1 (0.15.2 available)
  intl 0.17.0 (0.18.0 available)
  io 1.0.3 (1.0.4 available)
  js 0.6.5 (0.6.7 available)
  json_annotation 4.7.0 (4.8.0 available)
  logging 1.1.0 (1.1.1 available)
  matcher 0.12.13 (0.12.15 available)
  meta 1.8.0 (1.9.1 available)
  mime 1.0.2 (1.0.4 available)
  multicast_dns 0.3.2+2 (0.3.2+3 available)
  native_stack_traces 0.5.2 (0.5.5 available)
  node_preamble 2.0.1 (2.0.2 available)
  path 1.8.2 (1.8.3 available)
  petitparser 5.1.0 (5.3.0 available)
  pubspec_parse 1.2.1 (1.2.2 available)
  source_maps 0.10.11 (0.10.12 available)
  sse 4.1.1 (4.1.2 available)
  test 1.22.0 (1.24.1 available)
  test_api 0.4.16 (0.5.1 available)
  test_core 0.4.20 (0.5.1 available)
  vm_service 9.4.0 (11.3.0 available)
  web_socket_channel 2.2.0 (2.3.0 available)
  webdriver 3.0.1 (3.0.2 available)
Got dependencies in ../../../../nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped/packages/flutter_tools!
Cannot open file, path = '../../../../nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped/packages/flutter_tools/pubspec.lock' (OS Error: Read-only file system, errno = 30)
pub get failed
command: "/nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped/bin/cache/dart-sdk/bin/dart __deprecated_pub --color --directory
../../../../nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped/packages/flutter_tools get --example"
pub env: {
  "FLUTTER_ROOT": "/nix/store/6kg35py06f1jvnmglm51nxchy1gcbc3y-flutter-3.7.9-unwrapped",
  "PUB_ENVIRONMENT": "flutter_cli:get",
  "PUB_CACHE": "/home/arch/.pub-cache",
}
exit code: 66
```
I have added the above repository to the flake, locked it to the latest commit
```nix
    flutterNixpkgs = {
      type = "github";
      owner = "gilice";
      repo = "nixpkgs";
      rev = "dd242357fde311d4695d265baebd232a7ad7cf1a";
    };
```
And I've added `flutterPkgs.flutter` to the `buildInputs` (for the `mkShell`).
