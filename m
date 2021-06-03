From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 2.0.3 -> 2.2.1
Date: Thu, 03 Jun 2021 10:10:10 +0000
Message-ID: <125365.c853754717@nixpkgs.nixlore.dev>
In-Reply-To: <125365@nixpkgs.nixlore.dev>
References: <125365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-853754717
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I just figured I could look at the derivation with `nix show-derivation` and confirm what I suspected. So in my case, if I evaluate the pkgs.flutter attribute of my nixpkgs fork in the nix repl, I get this drv: `$DRV=/nix/store/kr5m6l5apvrq7j9igra55wflcayfqvkm-flutter-2.2.1.drv` and if I do `nix show-derivation $DRV` I see that it gets another drv `/nix/store/1wdsrfa2gy74w6wqy8xgknky7aph3fcb-flutter-2.2.1-unwrapped.drv` in its inputDrvs and if I do nix-shell with the latter drv, then I get dropped into the build environment for flutter with unpackPhase and patchPhase etc defined.

Yay, I'm learning stuff ^^
