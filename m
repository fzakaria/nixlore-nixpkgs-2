From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client "Launch on System Startup" links by using a absolute path to the nextcloud-client executable
Date: Fri, 15 Oct 2021 22:42:03 +0000
Message-ID: <141816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141816
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When enabling the "Launch on System Startup" setting in the nextcloud-client, the created `.desktop` reference in the autostart directory points to the **exact** application binary location that is currently run.
* Therefore, an update of nextcloud-client will not change the nextcloud-client that will be started on startup. It will continue to use the old version.
* Also, the old nextcloud-client, which is autostarted, will generally not be cleared by garbage collection because it will be running (assuming the user did not explicitly exit the nextcloud-client).
* In addition, the autostart entry points to the `.nextcloud-wrapped` and not `nextcloud`, which results in various environment variables not being set. (It did **not** seem to result in any issues, though.)

### Expected behavior
When enabling the "Launch on System Startup", the created autostart entry should reference nextcloud-client in a relative way. For example, by using "nextcloud", which is going to be available on the `PATH` and pointing to the current nextcloud-client binary.

### Additional context
#### The created autostart entry:
```
[Desktop Entry]
Name=Nextcloud
GenericName=File Synchronizer
Exec="/nix/store/64nr8xsllfpz74fj3gysdbmdy6c01p3i-nextcloud-client-3.2.1/bin/.nextcloud-wrapped" --background
Terminal=false
Icon=Nextcloud
Categories=Network
Type=Application
StartupNotify=false
X-GNOME-Autostart-enabled=true
X-GNOME-Autostart-Delay=10
```
#### Code of the nextcloud-client creating the entry:
https://github.com/nextcloud/desktop/blob/3fd4d5cd4b4ecea8574e4ab7fd2d8f0d0f0b654d/src/common/utility_unix.cpp#L81-L93

#### Proposal
Add a patch which is going to change
https://github.com/nextcloud/desktop/blob/3fd4d5cd4b4ecea8574e4ab7fd2d8f0d0f0b654d/src/common/utility_unix.cpp#L79

into
```cpp
const QString executablePath = runningInsideAppImage ? appImagePath : "nextcloud";
```
Or, it may be more stable changing the entry code directly; so, changing https://github.com/nextcloud/desktop/blob/3fd4d5cd4b4ecea8574e4ab7fd2d8f0d0f0b654d/src/common/utility_unix.cpp#L86

into
```cpp
<< QLatin1String("Exec=") << "nextcloud --background\n"
```
### Notify maintainers
@caugner

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3787.564cb4d81d4 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(dostalmn): `""`
 - channels(root): `"nixos-21.05.3787.564cb4d81d4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.nextcloud-client
# a list of nixos modules affected by the problem
module: -
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141816
