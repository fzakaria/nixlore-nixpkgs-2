From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Wed, 21 Apr 2021 01:39:06 +0000
Message-ID: <118005.c823711880@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-823711880
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `systemctl` bits need to be handled by a NixOS module, not the package. We could try reusing some of the upstream unit files though while writing it, and generally the module would mostly be installing the unit files in an appropriate place and ensuring that an invite (maybe read from a file outside /nix/store? since an invite, even one-time only, could be misused to get an attacker-controlled machine onto the network) will be processed before the network connection gets established.
