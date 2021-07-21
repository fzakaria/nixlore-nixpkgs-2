From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Wed, 21 Jul 2021 12:15:58 +0000
Message-ID: <130882.c884143670@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-884143670
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Archlinux uses dkms to build linux kernel modules. In NixOS we don't need that, we build kernel modules not on the target machine but in our CI, which is faster and less brittle. If you run `make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build  
      INSTALL_MOD_PATH=$out M=$(pwd) modules_install` in install phase like in the macbook driver example it will automatically create the right installation directory.
