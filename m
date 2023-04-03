From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Mon, 03 Apr 2023 23:24:57 +0000
Message-ID: <218545.rc1156541813@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1155379839@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1155379839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1156541813
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,369 @@
> [...]
> +            ${optionalString (httpProxy != null)              "--httpProxy=${httpProxy}"} \
> +            ${optionalString (soMark != null)                 "--soMark=${toString soMark}"} \
> +            ${optionalString (upgradePathPrefix != null)      "--upgradePathPrefix=${upgradePathPrefix}"} \
> +            ${optionalString (hostHeader != null)             "--hostHeader=${hostHeader}"} \
> +            ${optionalString (tlsSNI != null)                 "--tlsSNI=${tlsSNI}"} \
> +            ${optionalString tlsVerifyCertificate             "--tlsVerifyCertificate"} \
> +            ${optionalString (websocketPingInterval != null) "--websocketPingFrequency=${toString websocketPingInterval}"} \
> +            ${optionalString (upgradeCredentials != null)     "--upgradeCredentials=${upgradeCredentials}"} \

if that's clear to all involved then that's probably fine (especially since we can't fix it). the extended warnings are clear enough, only `environmentFile` could need a note as well.
