From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 21 Aug 2022 19:19:57 +0000
Message-ID: <187775.rc950888945@nixpkgs.nixlore.dev>
In-Reply-To: <187775.patch.4dfa0d23241a@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.patch.4dfa0d23241a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r950888945
X-GitHub-Login: SuperSandro2000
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

Is this patch custom made? If so please clean it up, eg embeddedDirectoryPermissions is not used. If not please fetchpatch it.
