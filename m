From: "daanrs" <daanrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn 3.11.1 couldn't find acceptable executables for nmcli
Date: Fri, 13 May 2022 17:36:34 +0000
Message-ID: <172831.c1126287688@nixpkgs.nixlore.dev>
In-Reply-To: <172831@nixpkgs.nixlore.dev>
References: <172831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172831#issuecomment-1126287688
X-GitHub-Login: daanrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding networkmanager to propagatedBuildInputs for either protonvpn-cli or protonvpn-nm-lib worked! Adding it to buildInputs did not work. (I figured you probably meant propagatedBuildInputs but I'm not super clear on the difference so I tried both)

I'm not sure if I did everything right, but I did the following:

* cloned nixpkgs
* added networkmanager to propagatedBuildInputs
* ran nix build '.#protonvpn-cli'
* executed ./result/bin/protonvpn
