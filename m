From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 16 Jan 2022 13:12:43 +0000
Message-ID: <150488.rc785439558@nixpkgs.nixlore.dev>
In-Reply-To: <150488.patch.c42362918379@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.patch.c42362918379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r785439558
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +, gtk3
> +, nordzy-theme-name ? "Nordzy"

```suggestion
```
Are you adding this argument because otherwise it uses the name of the derivation as the icon name (`share/icons/nordzy-icon-theme-unstable-2021-12-14`), or because you think it may useful to use a name different from the default name?

If the first, it suffices to unset the `name`environment variable before running `install.sh`, as shown below.
