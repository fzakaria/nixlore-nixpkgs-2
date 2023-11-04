From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher fails to launch Minecraft due to java not finding GLIBC
Date: Sat, 04 Nov 2023 20:21:55 +0000
Message-ID: <218221.c1793545800@nixpkgs.nixlore.dev>
In-Reply-To: <218221@nixpkgs.nixlore.dev>
References: <218221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218221#issuecomment-1793545800
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

everything in the `jdk` attributes of the wrapper will added to `PRISMLAUNCHER_JAVA_PATHS`, which will in turn allow you to select the specific jdk in the launcher's ui. by default, only `jdk8` and `jdk17` are in this attribute, but you can override them like so

```nix
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    (prismlauncher.override { jdks = [ zulu8 zulu17 ]; })
  ];
}
```

the default `jdks` argument should be working fine on 23.05 and unstable though, so i'm not sure how this problem has come back
