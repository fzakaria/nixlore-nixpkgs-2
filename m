From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Tue, 26 Oct 2021 00:26:18 +0000
Message-ID: <142891.rc736056110@nixpkgs.nixlore.dev>
In-Reply-To: <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
References: <142891@nixpkgs.nixlore.dev> <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142891#discussion_r736056110
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,67 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.xmrig = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      description = "XMRig Mining Software Service";
> +      serviceConfig = {
> +        ExecStartPre = "${cfg.package}/bin/xmrig --config=${configFile} --dry-run";
> +        ExecStart = "${cfg.package}/bin/xmrig --config=${configFile} --background";

I think you do **not** need the `--background` flag because it is not `forking`. You should remove `--background` and confirm the service still works.
