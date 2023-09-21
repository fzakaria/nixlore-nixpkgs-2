From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: fix blackbox exporter
Date: Thu, 21 Sep 2023 06:48:22 +0000
Message-ID: <256421.rc1332554836@nixpkgs.nixlore.dev>
In-Reply-To: <256421.patch.9b32b5307cbd@nixpkgs.nixlore.dev>
References: <256421@nixpkgs.nixlore.dev> <256421.patch.9b32b5307cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256421#discussion_r1332554836
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
> @@ -21,7 +21,7 @@ let
>        throw
>        "${logPrefix}: configuration file must not reside within /tmp - it won't be visible to the systemd service."
>      else
> -      true;
> +      file;

The check itself also seems weird to me. Why does someone write configurations to /tmp, which is known not to be a secure path for hard-coded filenames https://owasp.org/www-community/vulnerabilities/Insecure_Temporary_File ?
