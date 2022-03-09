From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scarab Hollow Knight mod installer
Date: Wed, 09 Mar 2022 08:02:44 +0000
Message-ID: <162865.c1062651179@nixpkgs.nixlore.dev>
In-Reply-To: <162865@nixpkgs.nixlore.dev>
References: <162865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162865#issuecomment-1062651179
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time @Leixb, but I'm not getting far with those hints. That packaging binaries article looks beyond me. There's a bunch of context missing, such as how to actually call/build/instantiate/derive/realize the big chunk of Nix code the article starts with.

And `steam-run` fails:
```console
$ steam-run ~/download/linux/Scarab 
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.TextInfo..cctor()
   at System.String.ToLowerInvariant()
   at System.UriParser.IsKnownScheme(System.String)
   at Avalonia.Shared.PlatformSupport.AssetLoader.RegisterResUriParsers()
   at Avalonia.Shared.PlatformSupport.StandardRuntimePlatformServices.Register(System.Reflection.Assembly)
   at Avalonia.AppBuilder+<>c.<.ctor>b__0_0(Avalonia.AppBuilder)
   at Avalonia.Controls.AppBuilderBase`1+<>c__DisplayClass44_0[[System.__Canon, System.Private.CoreLib, Version=6.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]].<.ctor>b__0()
   at Avalonia.Controls.AppBuilderBase`1[[System.__Canon, System.Private.CoreLib, Version=6.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]].Setup()
   at Avalonia.Controls.AppBuilderBase`1[[System.__Canon, System.Private.CoreLib, Version=6.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]].SetupWithLifetime(Avalonia.Controls.ApplicationLifetimes.IApplicationLifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime[[System.__Canon, System.Private.CoreLib, Version=6.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]](System.__Canon, System.String[], Avalonia.Controls.ShutdownMode)
   at Scarab.Program.Main(System.String[])
```
libicu seems to be some weird APT-related thing, and [not directly installable on NixOS](https://github.com/NixOS/nixpkgs/issues/43555).
