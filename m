From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Tue, 25 Apr 2023 14:02:32 +0000
Message-ID: <201027.c1521846153@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1521846153
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this fails to build using merge commit [9096817](https://github.com/NixOS/nixpkgs/commit/9096817104bae9d7bfa214c4486ef8c6df6bf34b)
> 
> ```
> nix-build -A flutter
> these 20 derivations will be built:
>   /nix/store/47m7nl28jk3nh47mf36b2807gx50g4sr-source.drv
>   /nix/store/yspn0q357wzbzmw2pa9l19194dyb8zj5-source.drv
>   /nix/store/8v8a0cpkk5dgaw0cnsxwg32zi0mfrii1-flutter-artifact-android-x86-jit-release-artifacts-1a65d409c7a1438a34d21b60bf30a6fd5db59314.drv
>   /nix/store/yqd15cbi655kj6ysx5n1bjn1y71lydc5-source.drv
>   /nix/store/cyhfnbm1v2gv4k864kjfqzxnba94fmrb-flutter-artifact-android-arm64-release-linux-x64-1a65d409c7a1438a34d21b60bf30a6fd5db59314.drv
>   /nix/store/y0kyyb5h946xpdw51k9g3lw3wf187yl9-source.drv
>   /nix/store/dvfiwhfq7g0azpywqxbf8dcnn0zmr03s-flutter-artifact-android-arm-artifacts-1a65d409c7a1438a34d21b60bf30a6fd5db59314.drv
>   /nix/store/61grn00z09rs758ds8x01vgvlzv38s4x-source.drv
>   /nix/store/hk65klcklshkfdqjh0pb9bgrvm81jsar-flutter-artifact-linux-x64-release-linux-x64-flutter-gtk-1a65d409c7a1438a34d21b60bf30a6fd5db59314.drv
>   /nix/store/5mvrsprslvr0fg225xymjvyk15il8g45-source.drv
>   /nix/store/j6fgf61bpndxi0ivphdyh5hx6w117h61-flutter-artifact-linux-x64-profile-linux-x64-flutter-gtk-1a65d409c7a1438a34d21b60bf30a6fd5db59314.drv
>   /nix/store/zaja9cgsn70ipdap8aknrb3w46fwdxnx-source.drv
>   /nix/store/s7mdfiy6q45zysx88f7xmcw4qy00szxc-flutter-artifact-android-x64-release-artifacts-1a65d409c7a1438a34d21b60bf30a6fd5db59314.drv
>   /nix/store/498dcxxl3s507wjc55llgh6sg2c2a9rc-flutter-engine-artifacts-3.7.12.drv
>   /nix/store/blbnc97qi1l3969y8rfr6v4b8b8z9sk8-source.drv
>   /nix/store/9xvdf179l0zrl85l83bqdak8byl0mdf4-dart-2.19.6.drv
>   /nix/store/6ar9khwcb5xsi0gifpk15gmhiy12adsr-flutter-3.7.12-unwrapped.drv
>   /nix/store/pnyjjl4d1lwhsrxg6mh52abdrm1zbvh4-flutter_immutable.drv
>   /nix/store/j6i4ibjckgrd5j6yl0i43yngl3i0hyrz-flutter-wrapped.drv
>   /nix/store/9wpmxw2f2fk5jy5gdnq0842b3jryd82c-flutter-wrapped-sdk-links.drv
> building '/nix/store/47m7nl28jk3nh47mf36b2807gx50g4sr-source.drv'...
> waiting for lock on '/nix/store/xbnq89ii1xfcvs4l5pdf583r1qf5lmhd-source'...
> building '/nix/store/blbnc97qi1l3969y8rfr6v4b8b8z9sk8-source.drv'...
> building '/nix/store/5mvrsprslvr0fg225xymjvyk15il8g45-source.drv'...
> building '/nix/store/y0kyyb5h946xpdw51k9g3lw3wf187yl9-source.drv'...
> building '/nix/store/yqd15cbi655kj6ysx5n1bjn1y71lydc5-source.drv'...
> building '/nix/store/yspn0q357wzbzmw2pa9l19194dyb8zj5-source.drv'...
> building '/nix/store/zaja9cgsn70ipdap8aknrb3w46fwdxnx-source.drv'...
> 
> trying https://storage.googleapis.com/flutter_infra_release/flutter/1a65d409c7a1438a34d21b60bf30a6fd5db59314/android-arm64-release/linux-x64.zip
> 
> trying https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.7.12-stable.tar.xz
> 
> trying https://storage.googleapis.com/flutter_infra_release/flutter/1a65d409c7a1438a34d21b60bf30a6fd5db59314/android-arm/artifacts.zip
> 
> trying https://storage.googleapis.com/dart-archive/channels/stable/release/2.19.6/sdk/dartsdk-linux-x64-release.zip
> 
> trying https://storage.googleapis.com/flutter_infra_release/flutter/1a65d409c7a1438a34d21b60bf30a6fd5db59314/linux-x64-profile/linux-x64-flutter-gtk.zip
> 
> trying https://storage.googleapis.com/flutter_infra_release/flutter/1a65d409c7a1438a34d21b60bf30a6fd5db59314/android-x86-jit-release/artifacts.zip
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>                                  Dload  Upload   Total   Spent    Left  Speed
>                                  Dload  Upload   Total   Spent    Left  Speed
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 
> trying https://storage.googleapis.com/flutter_infra_release/flutter/1a65d409c7a1438a34d21b60bf30a6fd5db59314/android-x64-release/artifacts.zip
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 9811k  100 9811k    0     0  20.1M      0 --:--:-- --:--:-- --:--:-- 20.1M
> unpacking source archive /build/linux-x64-flutter-gtk.zip
> error: hash mismatch in fixed-output derivation '/nix/store/5mvrsprslvr0fg225xymjvyk15il8g45-source.drv':
>          specified: sha256-RAsgupVF18IxLaP8tJ7XRQ8y/um46nlpA8fDITPwLqY=
>             got:    sha256-AnkLMPW3mwiXdiDz3Zo802QZRi+8EMCy4Mx2ODSbMOU=
> error: 1 dependencies of derivation '/nix/store/j6fgf61bpndxi0ivphdyh5hx6w117h61-flutter-artifact-linux-x64-profile-linux-x64-flutter-gtk-1a65d409c7a1438a34d21b60bf30a6fd5db59314.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/498dcxxl3s507wjc55llgh6sg2c2a9rc-flutter-engine-artifacts-3.7.12.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/6ar9khwcb5xsi0gifpk15gmhiy12adsr-flutter-3.7.12-unwrapped.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/9wpmxw2f2fk5jy5gdnq0842b3jryd82c-flutter-wrapped-sdk-links.drv' failed to build
> ```

The artifact in question does seem to have been rebuilt recently. Many addresses and a few instructions in the binaries have changed.

By amazing coincidence the file was stable for days and changed just now...
