From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Mon, 03 Apr 2023 23:20:56 +0000
Message-ID: <218545.rc1156539648@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1155379839@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1155379839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1156539648
X-GitHub-Login: cyclic-pentane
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

Hm, in that case this sounds like an inherent limitation of wstunnel, so there's nothing we can do about it really. It shouldn't be too bad though, because the wstunnel docs explicitly state that one shouldn't rely on it for security/privacy of connections and istesd use a layered solution like one with a VPN.
