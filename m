From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Fri, 22 Sep 2023 06:45:48 +0000
Message-ID: <245923.rc1333949116@nixpkgs.nixlore.dev>
In-Reply-To: <245923.rc1331993455@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev> <245923.rc1331993455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#discussion_r1333949116
X-GitHub-Login: RaHoni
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

Just looked at the Documentation for the [Data Types](https://www.bacula.org/11.0.x-manuals/en/main/Customizing_Configuration_F.html#SECTION0020240000000000000000) 

> A directory is either a quoted or non-quoted string.

So lets use quoted strings just for easier handling of special characters.
