From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Wed, 09 Nov 2022 22:28:10 +0000
Message-ID: <199596.c1309469295@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1309469295
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't have time to do actual digging yet, but seems like it's actually a matter of launching it / nixos weirdness rather then the package itself at fault:
  * if I run `syncthingtray` manually from the terminal it actually works as expected.   
  * if I have it launched by plasma's autostart it sits in the tray failed with the message above. 
  * if I have it launched as user systemd service through the according home-manager option, it fails to launch because it can not find the tray altogether (probably launched before plasma is ready).

So the question is, why is it different when launched from autostart... The message shows the right path in `/nix/store/` after all... 

(Disclaimer: total nixos noob here. Maybe it's obvious for a more experienced user...)
