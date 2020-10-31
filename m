From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/fossil-server: init
Date: Sat, 31 Oct 2020 14:11:41 +0000
Message-ID: <102221.rc515501082@nixpkgs.nixlore.dev>
In-Reply-To: <102221.rc515492117@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev> <102221.rc515492117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221#discussion_r515501082
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    networking.firewall.allowedTCPPorts = [ cfg.port ];
> +    systemd.services.fossil = {

Added the `user` and `group` options. I'm not sure if it's the best way, what do you think? The thing is that with customizable user/group, it's easy to manage permissions just by using `chmod`/`chown` and make `fossil` see _just_ what it needs to see. Also I'm not sure if `DynamicUser` would persist between reboots which is desirable.
