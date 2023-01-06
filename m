From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 19:23:29 +0000
Message-ID: <209192.rc1063718256@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063703707@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063703707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063718256
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +    wrapProgram $out/bin/cockpit-bridge \
> +      --suffix LD_LIBRARY_PATH : /run/current-system/sw/lib
> +
> +    wrapProgram $out/libexec/cockpit-certificate-helper \
> +      --prefix PATH : ${lib.makeBinPath [ coreutils ]} \
> +      --run 'cd $(mktemp -d)' \
> +      --prefix PATH : ${lib.makeBinPath [ coreutils openssl ]}

well, mktemp is in coreutils
