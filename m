From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 14:43:31 +0000
Message-ID: <209192.rc1063491792@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063482747@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063482747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063491792
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/nerf-node-modules.patch b/pkgs/servers/monitoring/cockpit/nerf-node-modules.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 518875d..72b51e0 100755
> +--- a/tools/node-modules
> ++++ b/tools/node-modules
> +@@ -7,6 +7,7 @@ V="${V-0}" # default to friendly messages
> + 
> + set -eu
> + cd "${0%/*}/.."
> ++exit 0

This script generates the package-lock.json and that requires internet access.

The node_modules vendoring repo they use has a hidden package-lock.json file that I just use.

Thats how I am dribbling the need of Internet access at build time
