From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 02 Feb 2026 11:04:37 +0000
Message-ID: <225601.c3834451541@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3834451541
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only correct way to handle this from the privacy perspective in my opinion would be to have an `openFirewall` option in the i2pd module that somehow finds out which port i2pd opened and then dynamically opens it using `nixos-firewall-tool` or other `networking.firewall.backend` agnostic tool during runtime if `networking.firewall.enable` is true.

But I imagine a mechanism of finding out which port i2pd decided to use wouldn't be robust, if possible at all.
Probably wouldn't be too bad if i2pd exposes this information on a socket or something.

And because of 
>But even if this PR adds a way to secretly specify the i2pd port, it will still be static and it will still have to be specified in plain text in the firewall rule definition because as far as I know the NixOS firewall module doesn't support secrets.

If one wants to just have a static **secret** port that is properly opened even when `networking.firewall.enable` is true(which is the sane default) this will still have to be done dynamically using `nixos-firewall-tool` or something after reading the secret to avoid specifying the port in plain text under `networking.firewall`
