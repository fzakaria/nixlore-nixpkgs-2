From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 11:58:33 +0000
Message-ID: <180598.rc916748117@nixpkgs.nixlore.dev>
In-Reply-To: <180598.patch.85f088766267@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.patch.85f088766267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916748117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.alps = {
> +      description = "alps is a simple and extensible webmail.";
> +      documentation = [ "https://git.sr.ht/~migadu/alps" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];

```suggestion
      after = [ "network.target" "network-online.target" ];
```
