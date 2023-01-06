From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 18:58:51 +0000
Message-ID: <209192.rc1063701403@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063481795@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063481795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063701403
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  configureFlags = [
> +    "--enable-prefix-only=yes"
> +    "--disable-pcp" # TODO: figure out how to package its dependency
> +    "--with-default-session-path=/run/wrappers/bin:/run/current-system/sw/bin"
> +  ];
> +
> +  fixupPhase = ''

```suggestion
  fixupPhase = ''
    runHook preFixup
    
```

and `runHook postFixup`at the end.
