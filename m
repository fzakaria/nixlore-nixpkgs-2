From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Fri, 26 May 2023 08:03:37 +0000
Message-ID: <233648.rc1206382261@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1205922897@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1205922897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1206382261
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,207 @@
> [...]
> +    systemd.services.slskd-logrotate = lib.mkIf cfg.enableLogrotate {
> +      description = "Logrotate for slskd logs";
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "slskd";
> +        ExecStart = [
> +          "${pkgs.fd}/bin/fd . /var/lib/slskd/logs/ -tf --changed-before 10d -x rm {}"
> +          "${pkgs.fd}/bin/fd . /var/lib/slskd/logs/ -tf -e log --changed-before 1d -x ${pkgs.gzip}/bin/gzip {}"

Oh yeah, I thought GNU find could only compare time between two files, thus needing to create a temporary file, but it isn't the case. I learned something!
