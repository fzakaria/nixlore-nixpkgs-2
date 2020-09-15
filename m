From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 13:15:44 +0000
Message-ID: <98044.rc488657381@nixpkgs.nixlore.dev>
In-Reply-To: <98044.r488665519@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.r488665519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488657381
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pygobject3
> +    libkeepass
> +
> +    (pykeepass.overridePythonAttrs (old: rec {
> +      version = "3.2.0";

Why does this version need to be pinned? Can you write a comment at least?
