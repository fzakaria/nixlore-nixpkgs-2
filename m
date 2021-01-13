From: "domust" <domust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Wed, 13 Jan 2021 18:19:42 +0000
Message-ID: <101864.c759630616@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-759630616
X-GitHub-Login: domust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chuahou I was under impression that writing service like [this](https://github.com/domust/nixpkgs/commit/4a0edd7145826d5fdeea6aa60c63c1368b6e03c4#diff-99ad26f740c99375ef45986993bb9f50b0c69db63364963ae5c45537752153a4R19) allows to have one line install just like in the docker example above, especially when the software is designed to be run as a service and stand alone package is not that useful on its own.

I've also added `environment.systemPackages = [ pkgs.nordvpn ];` to `vmtest.nix`. This time new vm does not even boot. Bootlogs show that both `dhcpcd.service` and `nscd.service` failed to start and ~the system just keeps trying to start them and never exits the boot loop~ it eventually booted but it does not accept the password found in `vmtest.nix` :confused: .
