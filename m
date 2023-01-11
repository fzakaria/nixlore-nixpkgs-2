From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Wed, 11 Jan 2023 11:34:47 +0000
Message-ID: <207567.rc1066887640@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1066887640
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,143 @@
> [...]
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" "~@privileged @resources @setuid @keyring" ];

apologies for revoking the approval, but we just reran the tests (*again*) and saw photoprism get caught in a coredump loop (so clearly we messed up before hitting approve). looks like `@resources` must be allowed for it to run at all.
```suggestion
        SystemCallFilter = [ "@system-service" "~@privileged @setuid @keyring" ];
```

not sure about the other groups, with those forbidden the test does complete (but we can't test whether it actually works as intended in all cases)
