From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying a custom emacs executable for the exwm.nix service
Date: Thu, 08 Jul 2021 20:15:31 +0000
Message-ID: <99424.c876715731@nixpkgs.nixlore.dev>
In-Reply-To: <99424@nixpkgs.nixlore.dev>
References: <99424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99424#issuecomment-876715731
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct design for this service would be:

- Create a new module called `programs.emacs` that manages an Emacs closure
- Make `services.emacs` use that module
- Make `services.xserver.windowManager.exwm` ensure that Exwm is in that closure
- Remove `services.xserver.windowManager.exwm.extraPackages`

For maximum flexibility and coherence.
