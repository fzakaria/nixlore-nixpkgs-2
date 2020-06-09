From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Tue, 09 Jun 2020 00:27:50 +0000
Message-ID: <89545.rc437071634@nixpkgs.nixlore.dev>
In-Reply-To: <89545.rc437046606@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.rc437046606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r437071634
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2lv2.nix b/pkgs/applications/audio/faust/faust2lv2.nix
> @@ -10,6 +10,6 @@ faust.wrapWithBuildEnv {
>  
>    baseName = "faust2lv2";
>  
> -  propagatedBuildInputs = [ boost lv2 qt4 which ];
> +  propagatedBuildInputs = [ boost lv2_1_16 qt4 which ];

faust2lv2 is a helper script for the faust compiler.
The package itself compiles just fine, with or without the patch applied, but when you use it to compile a faust program, you get the same error as the other packages:

```
lv2ui.cpp:1946:3: error: invalid conversion from 'void* (*)(const _LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*)' {aka 'void* (*)(const _LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)'} to 'void* (*)(const LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*)' {aka 'void* (*)(const LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)'} [-fpermissive]
make: *** [Makefile:231: KarplusStrongSingerSlaveui.o] Error 1
```
