From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisparr: init at 2.0.0.548 + nixos/whisparr: initial commit
Date: Sun, 05 Nov 2023 20:42:45 +0000
Message-ID: <244172.rc1382643421@nixpkgs.nixlore.dev>
In-Reply-To: <244172.patch.d6d7fe94d446@nixpkgs.nixlore.dev>
References: <244172@nixpkgs.nixlore.dev> <244172.patch.d6d7fe94d446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244172#discussion_r1382643421
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/whisparr.nix b/nixos/modules/services/misc/whisparr.nix
> @@ -0,0 +1,82 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = "${cfg.package}/bin/Whisparr -nobrowser -data='${cfg.dataDir}'";

```suggestion
        ExecStart = "${getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
```
