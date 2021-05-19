From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wooting: add xinput support
Date: Wed, 19 May 2021 19:13:28 +0000
Message-ID: <105370.rc635516757@nixpkgs.nixlore.dev>
In-Reply-To: <105370.patch.24e3870dc6db@nixpkgs.nixlore.dev>
References: <105370@nixpkgs.nixlore.dev> <105370.patch.24e3870dc6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105370#discussion_r635516757
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix b/pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wooting-xinput-udev-rules";
> +  version = "20201129";
> +
> +  # Source: https://wooting.helpscoutdocs.com/article/83-guide-configuring-xinput-support-for-the-wootings-under-linux
> +  src = [ ./wooting-xinput.rules ];

If you already vendored the text, you could probably use a trivial builder like `writeTextFile`
