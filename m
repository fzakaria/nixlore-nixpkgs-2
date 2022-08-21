From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 21 Aug 2022 23:48:42 +0000
Message-ID: <187775.rc950917977@nixpkgs.nixlore.dev>
In-Reply-To: <187775.rc950888945@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.rc950888945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r950917977
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/pomerium/external-envoy.diff b/pkgs/servers/http/pomerium/external-envoy.diff
> @@ -0,0 +1,50 @@
> [...]
> + 	"strconv"
> +@@ -36,8 +36,14 @@ import (
> + 
> + const (
> + 	configFileName = "envoy-config.yaml"
> ++	workingDirectoryName = ".pomerium-envoy"
> ++	embeddedEnvoyPermissions     fs.FileMode = 0o700
> ++	embeddedDirectoryPermissions fs.FileMode = 0o755

Yes -- it's an adaptation of the functionality that was removed upstream that allowed use of external envoy -- removed unused variable.
