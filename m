From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwedid: init at 0.3.2
Date: Sun, 16 Jul 2023 02:20:51 +0000
Message-ID: <237942.c1636955187@nixpkgs.nixlore.dev>
In-Reply-To: <237942@nixpkgs.nixlore.dev>
References: <237942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237942#issuecomment-1636955187
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But then also these udev rules are not really specific to rwedid. Maybe this specific udev rule should be included unconditionally on all nixos systems, so that users can easily get access to i2c devices by joining a group?

I would say I'm not experienced enough with i2c to judge that, I just copied the ddcutil i2c udev rules and they worked fine with the hardware. 

> Seems to be Linux-only software (as it requires a Linux kernel module).

Yeah you are right, the kernel module isn't really a problem but it uses linux only rust crates so..

I don't have really have hard feelings about the module, I can also just add a longDescription attribute that explains people they have to add the group and also install the package with `services.udev.packages =with pkgs; [ rwedid ];` that's what I usually tell other people when they have a package that needs some special settings set to work to make it a better user experience is better.
