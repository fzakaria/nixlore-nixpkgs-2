From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: harden service
Date: Thu, 20 May 2021 22:02:05 +0000
Message-ID: <118855.rc636504611@nixpkgs.nixlore.dev>
In-Reply-To: <118855.patch.f552bd52b5d4@nixpkgs.nixlore.dev>
References: <118855@nixpkgs.nixlore.dev> <118855.patch.f552bd52b5d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118855#discussion_r636504611
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -173,6 +173,41 @@ in
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallErrorNumber = "EPERM";
> +        SystemCallFilter = [ "@system-service" ];
> +
> +        # Required for ProtectSystem=strict
> +        BindPaths = [ "/var/lib/unifi" ];

```suggestion
        BindPaths = [ stateDir ];
```
