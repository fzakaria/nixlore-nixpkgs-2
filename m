From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifi6: 6.5.53 -> 6.5.54, nixos/unifi: Apply log4j2 mitigation
Date: Sun, 12 Dec 2021 02:48:51 +0000
Message-ID: <150329.rc767215536@nixpkgs.nixlore.dev>
In-Reply-To: <150329.patch.e992604bf0b4@nixpkgs.nixlore.dev>
References: <150329@nixpkgs.nixlore.dev> <150329.patch.e992604bf0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150329#discussion_r767215536
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -7,6 +7,7 @@ let
>      @${cfg.jrePackage}/bin/java java \
>          ${optionalString (cfg.initialJavaHeapSize != null) "-Xms${(toString cfg.initialJavaHeapSize)}m"} \
>          ${optionalString (cfg.maximumJavaHeapSize != null) "-Xmx${(toString cfg.maximumJavaHeapSize)}m"} \
> +        -Dlog4j2.formatMsgNoLookups=true \

one optional nit though: set this parameter only if the unifi package is known to be vulnerable (eg versionBefore "6.5.54")
