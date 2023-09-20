From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Wed, 20 Sep 2023 18:55:45 +0000
Message-ID: <245923.rc1332054159@nixpkgs.nixlore.dev>
In-Reply-To: <245923.rc1331993455@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev> <245923.rc1331993455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#discussion_r1332054159
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -9,6 +9,21 @@ with lib;
> [...]
> +      (
> +      [''TLS Enable = yes;'']
> +      ++ optional (tls_cfg.require != null) ''TLS Require = ${yes_no tls_cfg.require};''
> +      ++ optional (tls_cfg.certificate != null) ''TLS Certificate = "${tls_cfg.certificate}";''
> +      ++ [''TLS Key = "${tls_cfg.key}";'']
> +      ++ optional (tls_cfg.verifyPeer != null) ''TLS Verify Peer = ${yes_no tls_cfg.verifyPeer};''
> +      ++ optional (tls_cfg.allowedCN != { }) ''TLS Allowed CN = ${concatStringsSep " " (attrNames tls_cfg.allowedCN)};''
> +      ++ optional (tls_cfg.caCertificateFile != null) ''TLS CA Certificate File = ${tls_cfg.caCertificateFile};''

> As you can see at the [Bacula Docs](https://www.bacula.org/11.0.x-manuals/en/main/Configuring_Director.html#SECTION0021200000000000000000) under `TLS Allowed CN = ` you are not supposed to add quotes to `CA Certificate File`.

Correct me if I'm wrong, but while the example doesn't use quotes, `TLS CA Certificate File` accepts datatype `<Filename>` just like `TLS Key` and `TLS Certificate`. So shouldn't we treat these three options in the same way (meaning either quotes for all three of them or for none of them)?
