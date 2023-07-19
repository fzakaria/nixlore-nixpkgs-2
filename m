From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Musescore 4.1.0 segfault on launch
Date: Wed, 19 Jul 2023 20:57:01 +0000
Message-ID: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running musescore 4.1.0 from nixpkgs master causes a segfault on launch.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run musescore via `nix run nixpkgs/master#musescore`
2. Application starts to launch, with a small window appearing for a brief second, before crashing.

### Log file
```
nix run nixpkgs/master#musescore
13:51:44.623 | INFO  | main_thread | GlobalModule | onPreInit: log path: /home/huantian/.local/share/MuseScore/MuseScore4/logs/MuseScore_230719_135144.log
13:51:44.623 | INFO  | main_thread | GlobalModule | onPreInit: === Started MuseScore 4.1.0, build number  ===
13:51:44.624 | WARN  | main_thread | IpcSocket  | connect: failed connect to server
13:51:44.624 | WARN  | main_thread | IpcSocket  | connect: failed connect to server
13:51:44.624 | INFO  | main_thread | IpcSocket  | connect: success connected to ipc server
13:51:44.624 | INFO  | 139704377599680 | IpcServer  | listen: id: "312d7b4729a348df8a494861a9a2e50a" 
13:51:44.639 | WARN  | main_thread | DiagnosticsModule | onInit: crash handling disabled
13:51:44.657 | ERROR | main_thread | MuseSamplerLibHandler | MuseSamplerLibHandler: Unable to open MuseSampler library, path: /home/huantian/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
13:51:44.657 | ERROR | main_thread | MuseSamplerResolver | checkLibrary: Incompatible MuseSampler library; ignoring
13:51:44.657 | ERROR | main_thread | MuseSamplerLibHandler | MuseSamplerLibHandler: Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
13:51:44.657 | ERROR | main_thread | MuseSamplerResolver | checkLibrary: Incompatible MuseSampler library; ignoring
13:51:44.657 | WARN  | main_thread | Qt         | QIODevice::read (QFile, "/home/huantian/.local/share/MuseScore/MuseScore4/shortcuts.xml"): device not open
13:51:44.658 | WARN  | main_thread | Qt         | QIODevice::read (QFile, "/home/huantian/.local/share/MuseScore/MuseScore4/midi_mappings.xml"): device not open
13:51:44.666 | WARN  | main_thread | AbstractCloudService | readTokens: Could not find the tokens file: /home/huantian/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
13:51:44.666 | WARN  | main_thread | AbstractCloudService | readTokens: Could not find the tokens file: /home/huantian/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
13:51:44.844 | ERROR | main_thread | PluginsConfiguration | updatePluginsConfiguration: [401] The file does not exist
[1]    50556 segmentation fault (core dumped)  nix run nixpkgs/master#musescore
```

### Notify maintainers
@doronbehar @turion @vandenoever 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.11 (Tapir), 23.11.20230718.684c17c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - channels(huantian): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244409
