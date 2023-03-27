From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Mon, 27 Mar 2023 00:25:25 +0000
Message-ID: <221862.rc1148682744@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1148682744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/001-patch-wrapper.patch b/pkgs/applications/editors/pulsar/001-patch-wrapper.patch
> @@ -0,0 +1,28 @@
> +--- ./resources/pulsar.sh	2023-03-16 04:11:14.000000000 +0100
> ++++ ./resources/pulsar.sh	2023-03-24 14:37:13.468813964 +0100
> +@@ -123,22 +123,10 @@
> + elif [ $OS == 'Linux' ]; then
> +   SCRIPT=$(readlink -f "$0")
> + 
> +-  PULSAR_PATH="/opt/Pulsar/pulsar"
> ++  PULSAR_DEFAULT="/opt/Pulsar/pulsar"

We are already patching this and know this path is wrong, so we should just remove it
