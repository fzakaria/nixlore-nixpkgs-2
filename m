From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sourcehut secrets
Date: Fri, 02 Jul 2021 07:36:02 +0000
Message-ID: <126090.c872787637@nixpkgs.nixlore.dev>
In-Reply-To: <126090@nixpkgs.nixlore.dev>
References: <126090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126090#issuecomment-872787637
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek Are you planning on implementing this? I can't really use the current module without giving all users on my system access to the keys (they can obviously read the nix store) and also I keep my [nixos configs](https://github.com/pinpox/nixos) in public repository, which currently would expose the secret to the world.

>  So next best option is to have a config.ini.template in /etc/sr.ht and a service that fills in the details imperatively into the actual config.ini from non-nix-store'd files prior to services starting?

I think this is the way to go, there are other examples of modules doing this in nixpgks, I think [the mattermost module](https://github.com/NixOS/nixpkgs/blob/e9148dc1c30e02aae80cc52f68ceb37b772066f3/nixos/modules/services/web-apps/mattermost.nix#L178) does something similar using the `preStart` directive of the systemd unit.
