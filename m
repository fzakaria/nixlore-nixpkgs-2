From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 08 Jan 2023 19:05:29 +0000
Message-ID: <209192.rc1064188406@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042044@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064188406
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    runHook preFixup
> +
> +    patchShebangs \
> +      $out/libexec/cockpit-certificate-helper \
> +      $out/share/cockpit/motd/update-motd \
> +      $out/libexec/cockpit-desktop
> +
> +    PATH=${python3Packages.python.withPackages (p: with p;[ pygobject3 ])}/bin patchShebangs $out/libexec/cockpit-client

cockpit-client requires python with dependencies, in that case patchShebangs simulate like a wrapper

works pretty nice without having to propagate python to the global environment scope
