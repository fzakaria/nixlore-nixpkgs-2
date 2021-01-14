From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UnityHub does not work in nixos
Date: Thu, 14 Jan 2021 11:37:09 +0000
Message-ID: <109354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109354
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running a project in unityHub (new or existant), I get an error "Project you are opening contains compilation errors."

**To Reproduce**
Steps to reproduce the behavior:
1. Install unityhub (tested from unstable)
2. Run unityhub, get a free licence (i.e. download the proposed license file, submit online this licence using the provided link, and provide back the downloaded free file). You may already observe a first error, but unity will still continue to run:
```
Fontconfig warning: "/usr/share/fontconfig/conf.avail/05-reset-dirs-sample.conf", line 6: unknown element "reset-dirs"
Checking for update
Found version 2.4.2 (url: UnityHub.AppImage)
Downloading update from UnityHub.AppImage
updater cache dir: /home/leo/.cache/unityhub-updater
No cached update info available
Error: Error: APPIMAGE env is not defined
    at newError (/nix/store/6g76h69ifyrnk97c874qpcqc222c85dl-unityhub-extracted/resources/app.asar/node_modules/builder-util-runtime/out/index.js:212:17)
    at Object.task (/nix/store/6g76h69ifyrnk97c874qpcqc222c85dl-unityhub-extracted/resources/app.asar/node_modules/electron-updater/out/AppImageUpdater.js:106:52)
    at AppImageUpdater.executeDownload (/nix/store/6g76h69ifyrnk97c874qpcqc222c85dl-unityhub-extracted/resources/app.asar/node_modules/electron-updater/out/AppUpdater.js:741:25)
```
3. Install latest unityhub from the "install" tab of unity, I tried with linux, webgl, and windows modules:
![image](https://user-images.githubusercontent.com/2164118/104585246-0f661a00-5664-11eb-88c4-acb967601269.png)
4. Create a new project (I used the 2D templace, but the exact template seems to be irrelevant)
5. Run this project (may be automatic if you just created it. Note that I had some issues the very first time where I needed to restart unity hub a few times before seeing the project, now this part seems to work.
6. Observe the error "Project you are opening contains compilation errors. Entering Safe Mode allows you to resolve these errors without waiting for the rest of your project to import.":
![image](https://user-images.githubusercontent.com/2164118/104585606-8e5b5280-5664-11eb-8a58-4aaea20da8b4.png)
7. Click on "enter safe state". Observe empty errors:
![image](https://user-images.githubusercontent.com/2164118/104585741-c82c5900-5664-11eb-99cc-7eec61578428.png)


**Expected behavior**
I would expect not to have compilation errors.

**Notify maintainers**
@tesq0 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

NB: I installed unityhub from the local-nixos-unstable channel.

warning: unknown setting 'extra-sandbox-paths'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a, nixos-unstable-21.03pre257780.e9158eca70a"`
 - channels(me): `"local-nixos-unstable-21.03pre262347.257cbbcd3ab, test, home-manager, nixos-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109354
