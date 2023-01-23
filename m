From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitprompt-rs: init at 0.3.0
Date: Mon, 23 Jan 2023 03:26:51 +0000
Message-ID: <212151.rc1083625599@nixpkgs.nixlore.dev>
In-Reply-To: <212151.patch.ce563f610557@nixpkgs.nixlore.dev>
References: <212151@nixpkgs.nixlore.dev> <212151.patch.ce563f610557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212151#discussion_r1083625599
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitprompt-rs/default.nix b/pkgs/applications/version-management/gitprompt-rs/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "gitprompt-rs";
> +  version = "0.3.0";
> +
> +  prePatch = ''
> +     substituteInPlace src/main.rs \
> +       --replace 'Command::new("git")' 'Command::new("${git}/bin/git")'
> +  '';

Normally we use postPatch and order it after src for aesthetic reasons.
