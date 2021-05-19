From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow 'pipe' and 'pipe2' SystemCallFilters
Date: Wed, 19 May 2021 12:51:54 +0000
Message-ID: <123649.rc635208213@nixpkgs.nixlore.dev>
In-Reply-To: <123649.rc635203392@nixpkgs.nixlore.dev>
References: <123649@nixpkgs.nixlore.dev> <123649.rc635203392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123649#discussion_r635208213
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -859,7 +859,7 @@ in
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid";
> +        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid" "pipe" "pipe2" ];

Result:
```
# Blocked filters
SystemCallFilter=~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid
# Allowed filters
SystemCallFilter=pipe
SystemCallFilter=pipe2

```
