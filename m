From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 02 Apr 2023 21:47:00 +0000
Message-ID: <218545.rc1155379839@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1155379839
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

putting credentials into a command line will leak them at runtime. the warnings imply that using env files to provide these credentials is safe, but it very much isn't. we haven't looked at wstunnel in detail, but if there's no other way to provide credentials those warning should be a lot more scary

also notable: all unescaped arguments have access to systemd `%` specified expansion, which is probably not what anyone wants for passwords
