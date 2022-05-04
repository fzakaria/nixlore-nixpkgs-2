From: "dyaso" <dyaso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Wed, 04 May 2022 17:15:31 +0000
Message-ID: <124963.c1117603274@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1117603274
X-GitHub-Login: dyaso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So close!

First build attempt, starting with ~182 GB free, took between 9-11 hours downloading and compiling before getting an out-of-space error and 124 GB free -- presumably it deletes partial compilation results unless the whole thing's successful?

Cleared another ~25 GB, tried again; at one point saw it sitting still with the message "buildPhase completed in 5 hours 13 minutes 22 seconds" and 24 GB free, came back an hour later to same disk space error, attached below. Again, 124GB are now free.

It talks at the top about an Android physics library -- as an example, is there any way to disable that component? I don't need to package things, just to use the Editor.

Is there a way to avoid the 5 hours rebuild time each attempt, if only the installation step is failing? Or maybe i could run it from where it's built, without adding it to the store?

Otherwise, now attempting to clear a further 100 GB...

Final 124 lines of build output, from where the errors start appearing
```
[287/290] Link (lld) UnrealInsights
[288/290] Link (lld) libUnrealInsights-GameplayInsights.so
[289/290] WriteMetadata UnrealInsights.version
[290/290] WriteMetadata UnrealInsights.target
Total time in Parallel executor: 778.88 seconds
Total execution time: 782.26 seconds
buildPhase completed in 5 hours 13 minutes 22 seconds
installing
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3ExtensionsPROFILE.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3ExtensionsPROFILE.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPxPvdSDKCHECKED.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPxPvdSDKCHECKED.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CharacterKinematicCHECKED.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CharacterKinematicCHECKED.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CharacterKinematicPROFILE.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CharacterKinematicPROFILE.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CharacterKinematic.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CharacterKinematic.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3VehiclePROFILE.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3VehiclePROFILE.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPsFastXml.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPsFastXml.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPsFastXmlCHECKED.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPsFastXmlCHECKED.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPsFastXmlPROFILE.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPsFastXmlPROFILE.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3ExtensionsCHECKED.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3ExtensionsCHECKED.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CookingCHECKED.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CookingCHECKED.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3VehicleCHECKED.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3VehicleCHECKED.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPxFoundationPROFILE.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPxFoundationPROFILE.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3Cooking.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3Cooking.a': No space left on device
mv: error copying 'Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CHECKED.a' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x64/libPhysX3CHECKED.a': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/x86': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Android/ARM64': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Mac': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/HoloLens': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/TVOS': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Win64': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/IOS': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/PhysX3/Lib/Unix': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Protobuf': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Python3': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Qualcomm': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Re2': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/RenderDoc': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/SDL2': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/SPIRV-Reflect': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/ShaderConductor': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/SpeedTree': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Steamworks': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Tencent': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Unix': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/VHACD': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Vorbis': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Vulkan': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/WebRTC': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/WiX': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/WinHttp': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/Windows': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/WindowsMixedRealityInterop': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/asio': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/coremod': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/dlmalloc': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/fastJSON': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/glslang': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/heapprofd': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/hlslcc': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/jemalloc': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libJPG': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libOpus': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libPNG': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libPhonon': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libSampleRate': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libWebSockets': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libcurl': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libjpeg-turbo': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libstrophe': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/libxml2': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/llvm': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/metis': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/mimalloc': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/mtlpp': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/nanosvg': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/nvTextureTools': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/nvTriStrip': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/nvtesslib': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/openexr': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/portmidi': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/rpclib': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/vcpkg': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/xxhash': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/zlib': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/ThirdParty/HoloLens': No space left on device
mv: error copying 'Engine/Source/UnrealClient.Target.cs' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/UnrealClient.Target.cs': No space left on device
mv: error copying 'Engine/Source/UnrealEditor.Target.cs' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/UnrealEditor.Target.cs': No space left on device
mv: error copying 'Engine/Source/UnrealGame.Target.cs' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/UnrealGame.Target.cs': No space left on device
mv: error copying 'Engine/Source/UnrealServer.Target.cs' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Source/UnrealServer.Target.cs': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Content': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Saved': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Engine/Intermediate': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/FeaturePacks': No space left on device
mv: error copying 'GenerateProjectFiles.bat' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/GenerateProjectFiles.bat': No space left on device
mv: error copying 'GenerateProjectFiles.command' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/GenerateProjectFiles.command': No space left on device
mv: error copying 'GenerateProjectFiles.sh' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/GenerateProjectFiles.sh': No space left on device
mv: error copying 'LICENSE.md' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/LICENSE.md': No space left on device
mv: error copying 'Makefile' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Makefile': No space left on device
mv: error copying 'README.md' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/README.md': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Samples': No space left on device
mv: error copying 'Setup.bat' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Setup.bat': No space left on device
mv: error copying 'Setup.command' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Setup.command': No space left on device
mv: error copying 'Setup.sh' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Setup.sh': No space left on device
mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Templates': No space left on device
mv: error copying 'UE5.code-workspace' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/UE5.code-workspace': No space left on device
mv: error copying 'cpp.hint' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/cpp.hint': No space left on device
error: builder for '/nix/store/sj81r8ivbs5yh5nnm027gbd9sdrrxlmm-ue5-unwrapped-5.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > mv: error copying 'LICENSE.md' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/LICENSE.md': No space left on device
       > mv: error copying 'Makefile' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Makefile': No space left on device
       > mv: error copying 'README.md' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/README.md': No space left on device
       > mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Samples': No space left on device
       > mv: error copying 'Setup.bat' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Setup.bat': No space left on device
       > mv: error copying 'Setup.command' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Setup.command': No space left on device
       > mv: error copying 'Setup.sh' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Setup.sh': No space left on device
       > mv: cannot create directory '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/Templates': No space left on device
       > mv: error copying 'UE5.code-workspace' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/UE5.code-workspace': No space left on device
       > mv: error copying 'cpp.hint' to '/nix/store/hswpj3ll7w5if3xmrzmci6cbw2185vri-ue5-unwrapped-5.0.1/cpp.hint': No space left on device
       For full logs, run 'nix log /nix/store/sj81r8ivbs5yh5nnm027gbd9sdrrxlmm-ue5-unwrapped-5.0.1.drv'.
       note: build failure may have been caused by lack of free disk space
error: 1 dependencies of derivation '/nix/store/0cxlrwsiz80r6bq6dm9wsh1h40qih9zd-run-ue5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w6ihbnh5r2pb7p35b00k0kk5rkm58m2h-UnrealEditor-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kl2h16mmcjsagzj3c7s78nv2nbj5a4x2-UnrealEditor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6nw0s2jhk168jcl7qqap99hxd1v5a50h-UnrealEditor.drv' failed to build
```
