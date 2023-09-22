From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Fri, 22 Sep 2023 06:19:03 +0000
Message-ID: <245923.rc1333928963@nixpkgs.nixlore.dev>
In-Reply-To: <245923.rc1331993455@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev> <245923.rc1331993455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#discussion_r1333928963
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

Yes you are Correct. But I am honestly not completely sure  witch is the better way. Since on the one hand the Documentation does not use Quotes and therefor it is the recommended style. On the other hand I am not sure about special characters like space in filenames.
