From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio cannot launch the Android emulator
Date: Tue, 05 Apr 2022 12:28:31 +0000
Message-ID: <167343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167343
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried on 21.11 and unstable to use android-studio with the Android emulator. This worked some weeks ago, but currently I cannot open the emulator. I get the following output on the terminal:
```
2022-04-05 12:07:01,583 [  83661]   WARN -            #com.android.ddmlib - Adb connection Error:EOF 
2022-04-05 12:07:01,587 [  83665]   WARN -            #com.android.ddmlib - Cannot reach ADB server, attempting to reconnect. 
2022-04-05 12:07:02,314 [  84392]   WARN -            #com.android.ddmlib - * daemon not running; starting now at tcp:5037 
2022-04-05 12:07:02,385 [  84463]   WARN -            #com.android.ddmlib - * daemon started successfully 
2022-04-05 12:07:05,380 [  87458]   WARN -            #com.android.ddmlib - Adb connection Error:EOF 
2022-04-05 12:07:05,381 [  87459]   WARN -            #com.android.ddmlib - Cannot reach ADB server, attempting to reconnect. 
2022-04-05 12:07:07,310 [  89388]   WARN -            #com.android.ddmlib - * daemon not running; starting now at tcp:5037 
2022-04-05 12:07:07,379 [  89457]   WARN -            #com.android.ddmlib - * daemon started successfully 
2022-04-05 12:07:14,344 [  96422]   WARN -            #com.android.ddmlib - Adb connection Error:EOF 
2022-04-05 12:07:14,345 [  96423]   WARN -            #com.android.ddmlib - Cannot reach ADB server, attempting to reconnect. 
2022-04-05 12:07:14,811 [  96889]   WARN -            #com.android.ddmlib - * daemon not running; starting now at tcp:5037 
2022-04-05 12:07:14,881 [  96959]   WARN -            #com.android.ddmlib - * daemon started successfully 
2022-04-05 12:09:09,818 [ 211896]   WARN - n.process.BaseOSProcessHandler - Process hasn't generated any output for a long time.
If it's a long-running mostly idle daemon process, consider overriding OSProcessHandler#readerOptions with 'BaseOutputReader.Options.forMostlySilentProcess()' to reduce CPU usage.
Command line: /home/matthias/Android/Sdk/emulator/emulator -netdelay none -netspeed full -avd Pixel_XL_API_31 -qt-hide-window -grpc-use-token -idle-grpc-timeout 300 
java.lang.Throwable: Process creation:
	at com.intellij.execution.process.BaseOSProcessHandler.<init>(BaseOSProcessHandler.java:33)
	at com.android.tools.idea.avdmanager.EmulatorProcessHandler.<init>(EmulatorProcessHandler.java:36)
	at com.android.tools.idea.avdmanager.EmulatorRunner.start(EmulatorRunner.java:66)
	at com.android.tools.idea.avdmanager.AvdManagerConnection.continueToStartAvd(AvdManagerConnection.java:572)
	at com.android.tools.idea.avdmanager.AvdManagerConnection.continueToStartAvdIfAccelerationErrorIsNotBlocking(AvdManagerConnection.java:507)
	at com.android.tools.idea.avdmanager.AvdManagerConnection.lambda$startAvd$4(AvdManagerConnection.java:497)
	at com.google.common.util.concurrent.AbstractTransformFuture$AsyncTransformFuture.doTransform(AbstractTransformFuture.java:213)
	at com.google.common.util.concurrent.AbstractTransformFuture$AsyncTransformFuture.doTransform(AbstractTransformFuture.java:202)
	at com.google.common.util.concurrent.AbstractTransformFuture.run(AbstractTransformFuture.java:118)
	at com.google.common.util.concurrent.DirectExecutor.execute(DirectExecutor.java:30)
	at com.google.common.util.concurrent.AbstractFuture.executeListener(AbstractFuture.java:1213)
	at com.google.common.util.concurrent.AbstractFuture.complete(AbstractFuture.java:983)
	at com.google.common.util.concurrent.AbstractFuture.set(AbstractFuture.java:746)
	at com.google.common.util.concurrent.TrustedListenableFutureTask$TrustedFutureInterruptibleTask.afterRanInterruptibly(TrustedListenableFutureTask.java:131)
	at com.google.common.util.concurrent.InterruptibleTask.run(InterruptibleTask.java:133)
	at com.google.common.util.concurrent.TrustedListenableFutureTask.run(TrustedListenableFutureTask.java:78)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1128)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:628)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:668)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:665)
	at java.base/java.security.AccessController.doPrivileged(Native Method)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:665)
	at java.base/java.lang.Thread.run(Thread.java:829)
2022-04-05 12:10:41,088 [ 303166]   WARN - dea.sdk.SystemInfoStatsMonitor - CpuInfoFlags.fromExitCode(): unknown flag values '0x80' 
2022-04-05 12:12:06,361 [ 388439]   WARN -            #com.android.ddmlib - Adb connection Error:EOF 
2022-04-05 12:12:06,362 [ 388440]   WARN -            #com.android.ddmlib - Cannot reach ADB server, attempting to reconnect. 
2022-04-05 12:12:07,342 [ 389420]   WARN -            #com.android.ddmlib - * daemon not running; starting now at tcp:5037 
2022-04-05 12:12:07,412 [ 389490]   WARN -            #com.android.ddmlib - * daemon started successfully 
2022-04-05 12:12:09,615 [ 391693]   WARN - ger.EmulatorConnectionListener - Timed out after 300seconds waiting for emulator to come online. 
2022-04-05 12:12:10,033 [ 392111]   WARN -            #com.android.ddmlib - Adb connection Error:EOF 
2022-04-05 12:12:10,034 [ 392112]   WARN -            #com.android.ddmlib - Cannot reach ADB server, attempting to reconnect. 
2022-04-05 12:12:20,044 [ 402122]   WARN -            #com.android.ddmlib - * daemon not running; starting now at tcp:5037 
2022-04-05 12:12:20,112 [ 402190]   WARN -            #com.android.ddmlib - * daemon started successfully 
2022-04-05 12:12:27,917 [ 409995]   WARN -            #com.android.ddmlib - Adb connection Error:EOF 
2022-04-05 12:12:27,918 [ 409996]   WARN -            #com.android.ddmlib - Cannot reach ADB server, attempting to reconnect. 
2022-04-05 12:12:37,926 [ 420004]   WARN -            #com.android.ddmlib - * daemon not running; starting now at tcp:5037 
2022-04-05 12:12:37,995 [ 420073]   WARN -            #com.android.ddmlib - * daemon started successfully 
```
And after some time the following notification is shown:

![grafik](https://user-images.githubusercontent.com/2042030/161751291-2bffce58-0960-4bbb-857d-8a3014450775.png)

But it seems something is running:
```console
[matthias@tejo ~ ]$ ps ax|grep emu
 641229 pts/0    Sl+    0:02 /home/matthias/Android/Sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64 -netdelay none -netspeed full -avd Pixel_XL_API_31 -qt-hide-window -grpc-use-token -idle-grpc-timeout 300
 641234 pts/0    Sl+    0:00 /home/matthias/Android/Sdk/emulator/emulator64-crash-service -pipe 5 -ppid 1048 -data-dir /tmp/android-matthias/5bb3dd90-07b4-4924-ab9b-44d7d095bb1a
 642127 pts/1    S+     0:00 grep --color=auto --exclude-dir=.bzr --exclude-dir=CVS --exclude-dir=.git --exclude-dir=.hg --exclude-dir=.svn --exclude-dir=.idea --exclude-dir=.tox emu
[matthias@tejo ~ ]$ 
```
Running `ldd /home/matthias/Android/Sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64` on a normal terminal results in:
```console
	linux-vdso.so.1 (0x00007fff3b191000)
	libtcmalloc_minimal.so.4 => not found
	libutil.so.1 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libutil.so.1 (0x00007f18ef7f4000)
	libc++.so.1 => not found
	libdl.so.2 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libdl.so.2 (0x00007f18ef7ef000)
	librt.so.1 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/librt.so.1 (0x00007f18ef7e4000)
	libm.so.6 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libm.so.6 (0x00007f18ef6a1000)
	libpthread.so.0 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libpthread.so.0 (0x00007f18ef681000)
	libQt5WebEngineWidgetsAndroidEmu.so.5 => not found
	libQt5WebChannelAndroidEmu.so.5 => not found
	libQt5NetworkAndroidEmu.so.5 => not found
	libQt5QmlAndroidEmu.so.5 => not found
	libQt5WebSocketsAndroidEmu.so.5 => not found
	libQt5CoreAndroidEmu.so.5 => not found
	libQt5GuiAndroidEmu.so.5 => not found
	libQt5WidgetsAndroidEmu.so.5 => not found
	libQt5SvgAndroidEmu.so.5 => not found
	libX11.so.6 => not found
	libpulse.so.0 => not found
	libgcc_s.so.1 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libgcc_s.so.1 (0x00007f18ef663000)
	libc.so.6 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libc.so.6 (0x00007f18ef48e000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib64/ld-linux-x86-64.so.2 (0x00007f18ef7fb000)
```
But I don't know whether android-studio runs the emulator in a different environmetn.

I already deleted /home/matthias/Android completely and reinstalled the SDK using android-studio.

A clear and concise description of what the bug is.

### Steps To Reproduce
1. open `android-studio`
2. create new project
3. create new device
4. run the emulated device

### Expected behavior
Android emulator shows up as a new GUI window

### Screenshots
see above

### Additional context
I also tried this using `android-studio` from the unstable channel as well as `androidStudioPackages.dev` from unstable with the same results

### Notify maintainers
@fabianhjr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[matthias@tejo ~ ]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.07 MiB download, 0.34 MiB unpacked):
  /nix/store/h8lf018lfkq58qr6fdjabnwln8bi8m5k-stdenv-linux
  /nix/store/jr1ywzriqw9labw6flr8j9b78w0in11d-bash-interactive-5.1-p8-dev
copying path '/nix/store/jr1ywzriqw9labw6flr8j9b78w0in11d-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h8lf018lfkq58qr6fdjabnwln8bi8m5k-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.108, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336820.af0a9bc0e53, unstable-22.05pre366144.bc4b9eef3ce"`
 - channels(matthias): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167343
