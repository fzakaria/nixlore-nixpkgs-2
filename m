From: "X9VoiD" <X9VoiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-sta fails to build
Date: Tue, 29 Mar 2022 06:23:31 +0000
Message-ID: <166035.c1081450940@nixpkgs.nixlore.dev>
In-Reply-To: <166035@nixpkgs.nixlore.dev>
References: <166035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166035#issuecomment-1081450940
X-GitHub-Login: X9VoiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry but I no longer have a machine that uses that driver, but it looks like it's broken with linux 5.17. Here is the patch used by Arch: https://github.com/archlinux/svntogit-community/blob/packages/broadcom-wl-dkms/trunk/012-linux517.patch

Can confirm that this is working with
```
  boot.extraModulePackages = [ (config.boot.kernelPackages.broadcom_sta.overrideAttrs (old: {
    patches = old.patches ++ [
      (builtins.fetchurl {
        url = "https://raw.githubusercontent.com/archlinux/svntogit-community/5ec5b248976f84fcd7e3d7fae49ee91289912d12/trunk/012-linux517.patch";
        sha256 = "df557afdb0934ed2de6ab967a350d777cbb7b53bf0b1bdaaa7f77a53102f30ac";
      })
    ];
  })) ];
```
Will try to PR the patch.
