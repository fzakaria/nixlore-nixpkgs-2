From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 19:01:17 +0000
Message-ID: <209192.rc1063703068@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063703068
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +    wrapProgram $out/share/cockpit/motd/update-motd \
> +      --prefix PATH : ${lib.makeBinPath [ gnused ]}
> +
> +    substituteInPlace $out/libexec/cockpit-desktop \
> +      --replace ' /bin/bash' ' ${bash}/bin/bash'
> +
> +    sed -i "s;\/usr;$out;" $out/share/polkit-1/actions/org.cockpit-project.cockpit-bridge.policy

```suggestion
    sed -i "s;/usr;$out;" $out/share/polkit-1/actions/org.cockpit-project.cockpit-bridge.policy
```

When you use `;` as separator in a sedition, there is no necessity to escape `/`. Indeed the `s` command support this in order to get rid of ugly escapes.
