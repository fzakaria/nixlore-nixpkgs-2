From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 08 Jan 2023 19:01:03 +0000
Message-ID: <209192.rc1064187871@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042023@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064187871
X-GitHub-Login: lucasew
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

`runtimeShell` actually includes the bin/bash part, solved that tho
