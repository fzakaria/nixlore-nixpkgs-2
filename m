From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet-sdk: 6.0.201 -> 6.0.202
Date: Sat, 23 Apr 2022 11:54:35 +0000
Message-ID: <168486.c1107459220@nixpkgs.nixlore.dev>
In-Reply-To: <168486@nixpkgs.nixlore.dev>
References: <168486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168486#issuecomment-1107459220
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very possibly! Feel free not to consider this blocking.
-------- Original Message --------
On 23 Apr 2022, 12:16, mdarocha wrote:

>> On darwin-aarch64, mono twice failed to build under nix run nixpkgs#nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/168486, but I don't yet know whether this is true on master. (And I'm going to bed now.)
>>
>> /nix/store/cmcl1jichs33ynwv5apzs8r8ndx2w2pi-bash-5.1-p16/bin/bash ../mkinstalldirs _tmpinst/bin
>> mkdir -p -- _tmpinst/bin
>> cp mono-wrapper _tmpinst/bin/mono
>> echo '#! /bin/sh' > _tmpinst/bin/ilasm ; \
>> r=`pwd`; m=`cd /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs && pwd`; \
>> echo 'exec "'"$r/_tmpinst/bin/mono"'" "'"$m/ilasm/ilasm.exe"'" "$@"' >> _tmpinst/bin/ilasm ; \
>> chmod +x _tmpinst/bin/ilasm
>> echo '#! /bin/sh' > _tmpinst/bin/csc ; \
>> r=`pwd`; m=`cd /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs && pwd`; \
>> echo 'exec "'"$r/_tmpinst/bin/mono"'" "'"/private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/external/roslyn-binaries/Microsoft.Net.Compilers/3.6.0/csc.exe"'" "$@"' >> _tmpinst/bin/csc ; \
>> chmod +x _tmpinst/bin/csc
>> echo '#! /bin/sh' > _tmpinst/bin/mcs ; \
>> r=`pwd`; m=`cd /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs && pwd`; \
>> echo 'exec "'"$r/_tmpinst/bin/mono"'" "'"$m/class/lib/net_4_x/mcs.exe"'" "$@"' >> _tmpinst/bin/mcs ; \
>> chmod +x _tmpinst/bin/mcs
>> echo '#! /bin/sh' > _tmpinst/bin/al ; \
>> r=`pwd`; m=`cd /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs && pwd`; \
>> echo 'exec "'"$r/_tmpinst/bin/mono"'" "'"$m/class/lib/net_4_x/al.exe"'" "$@"' >> _tmpinst/bin/al ; \
>> chmod +x _tmpinst/bin/al
>> if test -w /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs; then :; else chmod -R +w /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs; fi
>> cd /private/tmp/nix-build-mono-6.12.0.122.drv-1/mono-6.12.0.122/mcs && make --no-print-directory -s NO_DIR_CHECK=1 PROFILES='binary_reference_assemblies net_4_x xbuild_12 xbuild_14              ' CC='clang' all-profiles
>> mkdir -p -- build/deps
>> /nix/store/cmcl1jichs33ynwv5apzs8r8ndx2w2pi-bash-5.1-p16/bin/bash: line 1: mono: command not found
>> make[6]: *** [build/profiles/build.make:134: build/deps/basic-profile-check.exe] Error 127
>> *** The runtime 'mono' doesn't appear to be usable.
>> *** Trying the 'monolite-macos/1A5E0066-58DC-428A-B21C-0AD6CDAE2789' directory.
>> make[8]: *** [build/profiles/build.make:134: build/deps/basic-profile-check.exe] Segmentation fault: 11
>> *** The contents of your 'monolite-macos/1A5E0066-58DC-428A-B21C-0AD6CDAE2789' directory may be out-of-date
>> *** You may want to try 'make get-monolite-latest'
>> make[8]: *** [build/profiles/build.make:117: do-profile-check-monolite] Error 1
>> make[7]: *** [build/profiles/build.make:93: do-profile-check] Error 2
>> make[6]: *** [build/profiles/build.make:129: do-profile-check-monolite] Error 2
>> make[5]: *** [build/profiles/build.make:93: do-profile-check] Error 2
>
> Hmm, mono should not be affected by these changes. I can't test this, since I have no access to Apple hardware, but the CI builds seem to have passed fine. Isn't it some issue with your local configuration?
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/168486#issuecomment-1107454651), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AAX6DVPBGJEZZ2PDW7D3N63VGPLZVANCNFSM5TKTJ7HQ).
> You are receiving this because you commented.Message ID: ***@***.***>
