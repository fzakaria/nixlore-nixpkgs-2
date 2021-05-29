From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 22:13:31 +0000
Message-ID: <124055.rc641989548@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc641989493@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc641989493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641989548
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    tests = { inherit (nixosTests) plausible; };
> +    updateScript = ./update.sh;
> +  };
> +
> +  postPatch = ''
> +    # Without this modification, tzdata tries to write in its store-path:
> +    # https://github.com/lau/tzdata#data-directory-and-releases
> +    echo 'config :tzdata, :data_dir, (System.get_env("PLAUSIBLE_TZDATA") || "/tmp/plausible_tzdata")' \

All of my comments are suggestion, feel free to do only the ones for which you have energy for.
