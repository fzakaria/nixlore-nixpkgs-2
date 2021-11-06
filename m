From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Sat, 06 Nov 2021 11:52:39 +0000
Message-ID: <144761.rc744116777@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.2128f173641a@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.2128f173641a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r744116777
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch b/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch
> @@ -0,0 +1,40 @@
> +From f318f525149b06365e9f0c7f642f09f401c3e1c1 Mon Sep 17 00:00:00 2001
> +From: =?UTF-8?q?F=C3=A9lix=20Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
> +Date: Fri, 5 Nov 2021 15:40:13 +0100
> +Subject: [PATCH] oslogin: add disable toggle in conf file

Please reword this patch - we should send this upstream, so it should be reworded a bit (to explain this is about NixOS, which doesn't want to use the imperative install/uninstall bits) - and maybe add some more comments to their code, so it's clear why the config boolean is read.

In another context, upstream seems to have been [open to accept patches](https://github.com/GoogleCloudPlatform/guest-oslogin/issues/33#issuecomment-832116232), as long as it doesn't impair other users - so a config option disabling the "installation" phases in their daemon might be accepted.
