From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scarab Hollow Knight mod installer
Date: Sat, 05 Mar 2022 08:49:52 +0000
Message-ID: <162865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162865
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Game mod installers are often fiddly to set up, which makes them a perfect match for reproducible Nix derivations. Scarab is a cross-platform mod installer for Hollow Knight. However, the [latest ELF executable](https://github.com/fifty-six/Scarab/releases/tag/v1.10.0.0) fails to run:
```console
$ ./Scarab 
bash: ./Scarab: No such file or directory
```
ELF description:
```console
$ file Scarab
Scarab: ELF 64-bit LSB pie executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=0d78e22dc15d366dce0f9844639a3b96ac2e139d, for GNU/Linux 2.6.32, stripped, too many notes (256)
```
Fixing up the interpreter is not enough:
```console
$ nix-shell -p patchelf --run 'patchelf --set-interpreter "$(patchelf --print-interpreter $(which mkdir))" Scarab'
$ ./Scarab 
./Scarab: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```
I also tried building the project with [some help](https://github.com/fsprojects/fantomas/issues/412#issuecomment-798774514):
```console
export DOTNET_ROOT=$(dirname $(realpath $(which dotnet)))
$ dotnet build
Microsoft (R) Build Engine version 17.0.0+c9eb9dd64 for .NET
Copyright (C) Microsoft Corporation. All rights reserved.

  Determining projects to restore...
  Restored /home/username/dev/Scarab/Scarab.Tests/Scarab.Tests.csproj (in 328 ms).
  Restored /home/username/dev/Scarab/Scarab/Scarab.csproj (in 349 ms).
  GenerateAvaloniaResourcesTask -> Root: /home/username/dev/Scarab/Scarab, 3 resources, Output:obj/Debug/net6.0//Avalonia/resources
  avares -> name:/App.xaml, path: /home/username/dev/Scarab/Scarab/App.xaml, size:535, ItemSpec:App.xaml
  avares -> name:/Views/MainWindow.xaml, path: /home/username/dev/Scarab/Scarab/Views/MainWindow.xaml, size:298, ItemSpec:Views/MainWindow.xaml
  avares -> name:/Assets/omegamaggotprime.ico, path: /home/username/dev/Scarab/Scarab/Assets/omegamaggotprime.ico, size:124504, ItemSpec:Assets/omegamaggotprime.ico
  Scarab -> /home/username/dev/Scarab/Scarab/bin/Debug/net6.0/Scarab.dll
  GenerateAvaloniaResourcesTask -> Root: /home/username/dev/Scarab/Scarab.Tests, 0 resources, Output:obj/Debug/net6.0//Avalonia/resources
  Scarab.Tests -> /home/username/dev/Scarab/Scarab.Tests/bin/Debug/net6.0/Scarab.Tests.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:02.51
$ ./Scarab/bin/Debug/net6.0/Scarab
```
The application just returns immediately with exit code 0, but creates this log:
```text
$ cat ModInstaller_Error_22-03-05\ 22-20-24.log 
System.DllNotFoundException: Unable to load shared library 'libX11.so.6' or one of its dependencies. In order to help diagnose loading problems, consider setting the LD_DEBUG environment variable: liblibX11.so.6: cannot open shared object file: No such file or directory
   at Avalonia.X11.XLib.XInitThreads()
   at Avalonia.X11.AvaloniaX11Platform.Initialize(X11PlatformOptions options) in /_/src/Avalonia.X11/X11Platform.cs:line 54
   at Avalonia.AvaloniaX11PlatformExtensions.<>c__0`1.<UseX11>b__0_0() in /_/src/Avalonia.X11/X11Platform.cs:line 279
   at Avalonia.Controls.AppBuilderBase`1.Setup() in /_/src/Avalonia.Controls/AppBuilderBase.cs:line 303
   at Avalonia.Controls.AppBuilderBase`1.SetupWithLifetime(IApplicationLifetime lifetime) in /_/src/Avalonia.Controls/AppBuilderBase.cs:line 179
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime[T](T builder, String[] args, ShutdownMode shutdownMode) in /_/src/Avalonia.Controls/ApplicationLifetimes/ClassicDesktopStyleApplicationLifetime.cs:line 186
```
At this point I'm not sure how to fix it, and less sure how to formulate the fix as a Nix expression.

**Metadata**

* homepage URL: https://github.com/fifty-six/Scarab
* source URL: https://github.com/fifty-six/Scarab
* license: gpl3
* platforms: linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162865
