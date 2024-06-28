From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_When_I_try_to_open_xxxfile._ipynb_in_pycharm_=EF=BC=8C_I_ge?= =?utf-8?q?t_the_error_=E2=80=9CJCEF_is_not_supported_in_this_env...?= =?utf-8?q?=E2=80=9D?=
Date: Fri, 28 Jun 2024 12:19:49 +0000
Message-ID: <109347.c2196785145@nixpkgs.nixlore.dev>
In-Reply-To: <109347@nixpkgs.nixlore.dev>
References: <109347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109347#issuecomment-2196785145
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using one packaged in NixOS 24.05, which is using `jetbrains.jdk` (this is by default [all packages](https://github.com/NixOS/nixpkgs/blob/89c49874fb15f4124bf71ca5f42a04f2ee5825fd/pkgs/top-level/all-packages.nix#L31254-L31261)):

```
❯ ls -ldh `which pycharm-professional`
lrwxrwxrwx 1 root root 98 jan  1  1970 /run/current-system/sw/bin/pycharm-professional -> /nix/store/lg7q4zgn7k6b6h0h927am8x2j5fgay1r-pycharm-professional-2024.1.3/bin/pycharm-professional

❯ cat /run/current-system/nixos-version
24.05.1695.dd457de7e08c

❯ export | grep -e JAVA_HOME -e JDK_HOME
declare -x ANDROID_JAVA_HOME="/nix/store/hv81cwj3p77z4z35rybjmkv7a3d8gymb-jetbrains-jdk-jcef-17.0.8-b1000.8/lib/openjdk"
declare -x JAVA_HOME="/nix/store/hv81cwj3p77z4z35rybjmkv7a3d8gymb-jetbrains-jdk-jcef-17.0.8-b1000.8/lib/openjdk"
declare -x JDK_HOME="/nix/store/hv81cwj3p77z4z35rybjmkv7a3d8gymb-jetbrains-jdk-jcef-17.0.8-b1000.8/lib/openjdk"
```

And, it seems to be used as the boot runtime:

![image](https://github.com/NixOS/nixpkgs/assets/1643935/4b2c7991-7a3b-416d-95b1-9315e16f9d3d)
