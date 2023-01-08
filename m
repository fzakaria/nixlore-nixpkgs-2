From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 08 Jan 2023 22:54:10 +0000
Message-ID: <209192.rc1064215720@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042663@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064215720
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +        Documentation="man:cockpit-ws(8)";
> +        Wants="cockpit-motd.service";
> +      };
> +      socketConfig = {
> +        ListenStream=cfg.port;
> +        ExecStartPost= [
> +          "-${cfg.package}/share/cockpit/motd/update-motd \"\" localhost"
> +          "-${pkgs.coreutils}/bin/ln -snf active.motd /run/cockpit/motd"

This is the upstream approach.

/run/cockpit/motd starts pointing to the motd that says to enable the socket, when the socket is enabled  it changes /run/cockpit/motd to the motd that says that cockpit is accesible from $url, if that socket is disabled again then that link goes back to the first motd.

In my experience using it in both my machines, I think we could just use the enabled motd because the socket is always enabled and by just accessing port 9090 it wakes up the server.
