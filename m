From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rootless Docker service
Date: Thu, 16 Dec 2021 13:55:46 +0000
Message-ID: <150774.rc770559157@nixpkgs.nixlore.dev>
In-Reply-To: <150774.rc769756892@nixpkgs.nixlore.dev>
References: <150774@nixpkgs.nixlore.dev> <150774.rc769756892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150774#discussion_r770559157
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -0,0 +1,77 @@
> [...]
> +  options.virtualisation.docker.rootless = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        This option enables docker in a rootless mode, a daemon that manages
> +        linux containers. To interact with the daemon, one needs to set
> +        <command>DOCKER_HOST=unix://$XDG_RUNTIME_DIR/docker.sock</command>.

Good idea, I implemented that as `setSocketVariable` option, inspired by `ssh-agent` way of doing that.
