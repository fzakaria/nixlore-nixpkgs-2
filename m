From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH in initrd is broken because extra-utils.out/bin is linked to /bin/bin/ instead of /bin
Date: Fri, 26 Nov 2021 19:35:26 +0000
Message-ID: <147513.c980349282@nixpkgs.nixlore.dev>
In-Reply-To: <147513@nixpkgs.nixlore.dev>
References: <147513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147513#issuecomment-980349282
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i bet what you really want is 
```nix
boot.initrd = {
  extraUtilsCommands = ''
    copy_bin_and_libs ${pkgs.busybox}/bin/busybox
    copy_bin_and_libs ${pkgs.iproute2}/bin/ip
  '';
};
```
instead of extraFiles
