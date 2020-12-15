From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Tue, 15 Dec 2020 13:59:23 +0000
Message-ID: <106453.rc543363111@nixpkgs.nixlore.dev>
In-Reply-To: <106453.patch.7603e2c6b80d@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.patch.7603e2c6b80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r543363111
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav-unofficial-sigs.nix b/pkgs/tools/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,47 @@
> [...]
> +    clamd_pid="/run/clamav/clamd.pid"
> +    clamd_socket="/run/clamav/clamd.ctl"
> +    log_pipe_cmd="systemd-cat -t clamav-unofficial-sigs"
> +    enable_random="no"
> +    user_configuration_complete="yes"
> +    ' > $out/etc/clamav-unofficial-sigs/os.conf
> +
> +    wrapProgram $out/bin/clamav-unofficial-sigs \

Does this package need to include [perl](https://github.com/extremeshok/clamav-unofficial-sigs/blob/master/config/master.conf#L600..L608)?
