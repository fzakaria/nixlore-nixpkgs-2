From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Wed, 20 Sep 2023 17:52:32 +0000
Message-ID: <245923.rc1331993455@nixpkgs.nixlore.dev>
In-Reply-To: <245923.patch.38365b2952e1@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev> <245923.patch.38365b2952e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#discussion_r1331993455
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

```suggestion
      ++ optional (tls_cfg.allowedCN != { }) ''TLS Allowed CN = ${concatStringsSep " " tls_cfg.allowedCN};''
      ++ [''TLS CA Certificate File = "${tls_cfg.caCertificateFile}";'']
```
