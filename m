From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 07 Jan 2023 20:08:44 +0000
Message-ID: <209192.rc1064042023@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064042023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ coreutils openssl ]} \
> +      --run 'cd $(mktemp -d)'
> +
> +    wrapProgram $out/share/cockpit/motd/update-motd \
> +      --prefix PATH : ${lib.makeBinPath [ gnused ]}
> +
> +    substituteInPlace $out/libexec/cockpit-desktop \
> +      --replace ' /bin/bash' ' ${bash}/bin/bash'

```suggestion
      --replace ' /bin/bash' ' ${runtimeShell}/bin/bash'
```
