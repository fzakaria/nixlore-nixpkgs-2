From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bitwig 3.2.7 does not start
Date: Fri, 22 Jan 2021 17:34:27 +0000
Message-ID: <110516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110516
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After updating Bitwig to 3.2.7, it no longer works. Bitwig 3.3.1 does not seem to be working either.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA bitwig-studio`.
2. run `bitwig-studio` from terminal.
3. splash screen shows up, but disappears while the following is printed to the terminal:

```
Setting up environment variables for Bitwig Studio
Environment variables setup for Bitwig Studio
About to start the following process:  /nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin/show-splash-gtk /nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/resources/splash-bitwig-studio.png
About to start the following process:  /nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin/BitwigStudio -Djava.class.path=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin/bitwig.jar:/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin/libs.jar:/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin/lwjgl.jar -Xms200m -Xmx2048m -XX:+UseConcMarkSweepGC -Djava.io.tmpdir=/tmp/bitwig-j-hui -DeulaPath=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/EULA.txt -DengineExecutable=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin/BitwigStudioEngine -DfactoryLibrary=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/Library -DresourceLocation=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/resources -DexecutableDir=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin32 -DexecutableDir64=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin -Dshow-file-dialog-command=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/bin/show-file-dialog-gtk3 -DsplashPid=7611 -Dnitro.include=/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/resources/nitro/std -Djava.awt.headless=true -XX:ErrorFile=./bitwig-studio-jvm-crash.log -XX:-UseLoopPredicate com.bitwig.flt.app.BitwigStudioMain
Java HotSpot(TM) 64-Bit Server VM warning: Option UseConcMarkSweepGC was deprecated in version 9.0 and will likely be removed in a future release.
Using log directory /home/j-hui/.BitwigStudio/log
[2021-01-22 12:29:57 float-main-app info] Starting application version 3.2.7 revision 3cc4bed0a8f58f84e5ca81f2a9ea16a798a32f0a
[2021-01-22 12:29:57 float-main-app info] Using Java version 12.0.2 from Oracle Corporation installed at/nix/store/kymxlh4c5f2nw16axjgxjzig1ygi6ddn-bitwig-studio-3.2.7/libexec/lib/jre
[2021-01-22 12:29:57 float-main-app info] Starting with arguments
[2021-01-22 12:30:00 float-main-app error] A serious error occurred starting the application - please contact Bitwig about the problem
Child process with PID 7612 exited with error code: 1
```

Similar output for 3.3.1. But not very helpful.

The log in `/home/j-hui/.BitwigStudio/log/` shows exactly what is already printed here (the lines with `float-main-app info`).

**Expected behavior**
Application starts.

**Notify maintainers**
@bfortz @michalrus @mrVanDalo 

**Metadata**

```
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev
copying path '/nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 20.09.2635.f5f66148b28 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2635.f5f66148b28, nixpkgs-unstable-21.03pre263579.495066a47fc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- bitwig-studio
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110516
