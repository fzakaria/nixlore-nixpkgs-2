From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Wed, 06 Apr 2022 15:50:37 +0000
Message-ID: <165756.c1090428674@nixpkgs.nixlore.dev>
In-Reply-To: <165756@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#issuecomment-1090428674
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the late reply!

When trying to launch the app from nixpkgs-review i get the following error:
```shell
[nix-shell:~/.cache/nixpkgs-review/pr-165756]$ ./results/ryujinx/bin/Ryujinx
00:00:00.001 |I| Configuration LogValueChange: EnableFileLog set to: True
00:00:00.013 |I| Configuration LogValueChange: BackendThreading set to: Auto
00:00:00.014 |I| Configuration LogValueChange: ResScale set to: 1
00:00:00.015 |I| Configuration LogValueChange: ResScaleCustom set to: 1
00:00:00.015 |I| Configuration LogValueChange: MaxAnisotropy set to: -1
00:00:00.017 |I| Configuration LogValueChange: AspectRatio set to: Fixed16x9
00:00:00.030 |N| Application PrintSystemInfo: Ryujinx Version: 1.1.89
00:00:00.039 |N| Application Print: Operating System: Linux 5.17.1 #1-NixOS SMP PREEMPT Mon Mar 28 08:03:22 UTC 2022 (X64)
00:00:00.039 |N| Application Print: CPU: 12th Gen Intel(R) Core(TM) i5-12400F ; 12 logical
00:00:00.040 |N| Application Print: RAM: Total 15844 MB ; Available 13596 MB
00:00:00.042 |N| Application PrintSystemInfo: Logs Enabled: Warning, Error
00:00:00.042 |N| Application PrintSystemInfo: Launch Mode: UserProfile
00:00:00.771 |E| Application Initialize: SDL2 initlaization failed with error "Failed loading libsndio.so.6: libsndio.so.6: cannot open shared object file: No such file or directory"
00:00:00.781 |E| Application : Unhandled exception caught: System.Exception: SDL2 initlaization failed with error "Failed loading libsndio.so.6: libsndio.so.6: cannot open shared object file: No such file or directory"
   at Ryujinx.SDL2.Common.SDL2Driver.Initialize() in /build/source/Ryujinx.SDL2.Common/SDL2Driver.cs:line 69
   at Ryujinx.Input.SDL2.SDL2GamepadDriver..ctor() in /build/source/Ryujinx.Input.SDL2/SDL2GamepadDriver.cs:line 23
   at Ryujinx.Ui.MainWindow..ctor(Builder builder) in /build/source/Ryujinx/Ui/MainWindow.cs:line 283
   at Ryujinx.Program.Main(String[] args) in /build/source/Ryujinx/Program.cs:line 172
Unhandled exception. System.Exception: SDL2 initlaization failed with error "Failed loading libsndio.so.6: libsndio.so.6: cannot open shared object file: No such file or directory"
   at Ryujinx.SDL2.Common.SDL2Driver.Initialize() in /build/source/Ryujinx.SDL2.Common/SDL2Driver.cs:line 69
   at Ryujinx.Input.SDL2.SDL2GamepadDriver..ctor() in /build/source/Ryujinx.Input.SDL2/SDL2GamepadDriver.cs:line 23
   at Ryujinx.Ui.MainWindow..ctor(Builder builder) in /build/source/Ryujinx/Ui/MainWindow.cs:line 283
   at Ryujinx.Program.Main(String[] args) in /build/source/Ryujinx/Program.cs:line 172
Aborted (core dumped)
```
Looks like I wrongfully removed this workaround for this in f8a419ba8fb8418f61d9afb0948eb5af3ead99f0, could you apply this:
```nix
  preInstall = ''
    # workaround for https://github.com/Ryujinx/Ryujinx/issues/2349
    mkdir -p $out/lib/sndio-6
    ln -s ${sndio}/lib/libsndio.so $out/lib/sndio-6/libsndio.so.6
  '';
```
