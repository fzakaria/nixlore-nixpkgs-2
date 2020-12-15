From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Tue, 15 Dec 2020 14:06:39 +0000
Message-ID: <106453.rc543368908@nixpkgs.nixlore.dev>
In-Reply-To: <106453.patch.7603e2c6b80d@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.patch.7603e2c6b80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r543368908
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav-unofficial-sigs.nix b/pkgs/tools/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/etc/clamav-unofficial-sigs
> +
> +    cp clamav-unofficial-sigs.sh $out/bin/clamav-unofficial-sigs
> +    chmod +x $out/bin/clamav-unofficial-sigs
> +
> +    cp config/master.conf $out/etc/clamav-unofficial-sigs

Is it possible to log to `stdout` instead of [files](https://github.com/extremeshok/clamav-unofficial-sigs/blob/b94125bb7f788dd3f5033f88758023998ade79a6/config/master.conf#L62)? That would be the ideal solution.

If there is no way to log to `stdout` then we should add `LogsDirectory = "clamav-unofficial-sigs";` to the unit as well.
