From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Wed, 01 Dec 2021 13:21:04 +0000
Message-ID: <147714.rc760177025@nixpkgs.nixlore.dev>
In-Reply-To: <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev> <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#discussion_r760177025
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/powerdns-admin.nix b/nixos/modules/services/web-apps/powerdns-admin.nix
> @@ -0,0 +1,107 @@
> [...]
> +        ProtectProc = "invisible";
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        # gunicorn needs setuid
> +        SystemCallFilter = [ "@system-service" "~@privileged @resources @keyring" "@setuid" ];

```suggestion
        SystemCallFilter = [ 
          "@system-service @setuid"
          "~@privileged @resources @keyring"
         ];
```

One allow and one deny list. Easier to parse that way.
