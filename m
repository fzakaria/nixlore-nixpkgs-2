From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages-libre fails on nixos-20.03
Date: Fri, 25 Sep 2020 15:24:32 +0000
Message-ID: <98764.c698992941@nixpkgs.nixlore.dev>
In-Reply-To: <98764@nixpkgs.nixlore.dev>
References: <98764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98764#issuecomment-698992941
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The below override worked for me, producing these paths:
- /nix/store/74mkz0nmkh0jvx3yj55qrc94prlhl2bl-linux-5.4.67/bzImage
- /nix/store/xag7yhlfb4ckwkgvzjsrdbv940kc9h6w-kernel-modules

```nix
{

boot.kernelPackages = with pkgs;
  recurseIntoAttrs (linuxPackagesFor (linux-libre.override {
    scripts = fetchsvn {
      url = "https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/";
      rev = "17624";
      sha256 = "0gs3mpiffny408l9kdrxpj48axarfb2fxvcw4w8zsz5wr7yig0n2";
    };
  }));

}
```
