From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ryujinx,yuzu-ea,yuzu-mainline}: bump
Date: Thu, 08 Jul 2021 17:43:08 +0000
Message-ID: <129492.c876625159@nixpkgs.nixlore.dev>
In-Reply-To: <129492@nixpkgs.nixlore.dev>
References: <129492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129492#issuecomment-876625159
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ryujinx seems to not find pulseaudio:
> 
> ```
> $ Ryujinx
> 00:00:00.002 |I| Configuration LogValueChange: EnableFileLog set to: True
> 00:00:00.035 |I| Configuration LogValueChange: ResScale set to: 1
> 00:00:00.038 |I| Configuration LogValueChange: ResScaleCustom set to: 1
> 00:00:00.038 |I| Configuration LogValueChange: MaxAnisotropy set to: -1
> 00:00:00.040 |I| Configuration LogValueChange: AspectRatio set to: Fixed16x9
> 00:00:00.047 |I| Configuration LogValueChange: EnableDockedMode set to: True
> 00:00:00.070 |I| Configuration LogValueChange: EnableVsync set to: True
> 00:00:00.070 |I| Configuration LogValueChange: EnableShaderCache set to: True
> 00:00:00.071 |I| Configuration LogValueChange: EnablePtc set to: True
> 00:00:00.071 |I| Configuration LogValueChange: EnableFsIntegrityChecks set to: True
> 00:00:00.071 |I| Configuration LogValueChange: FsGlobalAccessLogMode set to: 0
> 00:00:00.072 |I| Configuration LogValueChange: AudioBackend set to: OpenAl
> 00:00:00.073 |I| Configuration LogValueChange: MemoryManagerMode set to: HostMappedUnsafe
> 00:00:00.073 |I| Configuration LogValueChange: ExpandRam set to: False
> 00:00:00.073 |I| Configuration LogValueChange: IgnoreMissingServices set to: False
> 00:00:00.304 |N| Application PrintSystemInfo: Ryujinx Version: 1.0.6954
> 00:00:00.316 |N| Application Print: Operating System: Linux 5.12.14 #1-NixOS SMP Tue Jan 1 00:00:00 UTC 1980 (X64)
> 00:00:00.316 |N| Application Print: CPU: Intel(R) Core(TM) i7-10510U CPU @ 1.80GHz ; 8 logical
> 00:00:00.316 |N| Application Print: RAM: Total 15805 MB ; Available 1383 MB
> 00:00:00.320 |N| Application PrintSystemInfo: Logs Enabled: Info, Warning, Error, Guest, Stub
> 00:00:00.320 |N| Application PrintSystemInfo: Launch Mode: UserProfile
> 00:00:03.641 |E| Application Initialize: SDL2 initlaization failed with error "Failed loading libpulse-simple.so.0: libpulse-simple.so.0: cannot open shared object file: No such file or directory"
> 00:00:03.681 |E| Application : Unhandled exception caught: System.Exception: SDL2 initlaization failed with error "Failed loading libpulse-simple.so.0: libpulse-simple.so.0: cannot open shared object file: No such file or directory"
>    at Ryujinx.SDL2.Common.SDL2Driver.Initialize() in /build/source/Ryujinx.SDL2.Common/SDL2Driver.cs:line 69
>    at Ryujinx.Input.SDL2.SDL2GamepadDriver..ctor() in /build/source/Ryujinx.Input.SDL2/SDL2GamepadDriver.cs:line 23
>    at Ryujinx.Ui.MainWindow..ctor(Builder builder) in /build/source/Ryujinx/Ui/MainWindow.cs:line 259
>    at Ryujinx.Program.Main(String[] args) in /build/source/Ryujinx/Program.cs:line 157
> Unhandled exception. System.Exception: SDL2 initlaization failed with error "Failed loading libpulse-simple.so.0: libpulse-simple.so.0: cannot open shared object file: No such file or directory"
>    at Ryujinx.SDL2.Common.SDL2Driver.Initialize() in /build/source/Ryujinx.SDL2.Common/SDL2Driver.cs:line 69
>    at Ryujinx.Input.SDL2.SDL2GamepadDriver..ctor() in /build/source/Ryujinx.Input.SDL2/SDL2GamepadDriver.cs:line 23
>    at Ryujinx.Ui.MainWindow..ctor(Builder builder) in /build/source/Ryujinx/Ui/MainWindow.cs:line 259
>    at Ryujinx.Program.Main(String[] args) in /build/source/Ryujinx/Program.cs:line 157
> Aborted (core dumped)
> ```

Ah, this is due to the default audio backend being set to `SDL2`, which needs pulseaudio. I changed that on my machine, so I never noticed the issue. Should be all fixed now, thanks for the report!
