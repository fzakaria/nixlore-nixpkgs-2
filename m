From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 16 Sep 2023 00:30:08 +0000
Message-ID: <224881.rc1327876242@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1325328885@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1325328885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1327876242
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +, sqlite
> +, libidn2
> +, systemd
> +, stateDir ? "/etc/pihole"
> +, ...
> +}:
> +
> +(resholve.mkDerivation (finalAttrs: {

Apologies for the extra work. 

I'm not exactly sure what the best course of action is on resholve's end, but after reading around a bit it seems like a lot of the PRs for supporting this in more popular builders have bogged down, including a more general implementation that ~smells like what I'll need to update resholve to use. 

I went ahead and opened an issue to track this on my end:
- abathur/resholve#107
