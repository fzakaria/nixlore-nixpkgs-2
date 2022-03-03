From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Thu, 03 Mar 2022 22:41:33 +0000
Message-ID: <162535.rc819122754@nixpkgs.nixlore.dev>
In-Reply-To: <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r819122754
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/corosync/default.nix b/nixos/modules/services/cluster/corosync/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +      uidgid {
> +        uid: 0
> +        gid: 0
> +      }
> +    '';
> +
> +    systemd.tmpfiles.rules = [
> +      "d /var/lib/corosync 0700 root root -"

We should replace this with:
```nix
  systemd.services.corosync.serviceConfig = {
    StateDirectory = "corosync";
    StateDirectoryMode = "0700";
  };
```
