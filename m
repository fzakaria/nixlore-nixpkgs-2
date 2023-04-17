From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.wakatime-fish: init at 0.0.3
Date: Mon, 17 Apr 2023 08:08:30 +0000
Message-ID: <224606.rc1168332044@nixpkgs.nixlore.dev>
In-Reply-To: <224606.patch.32f10b45f845@nixpkgs.nixlore.dev>
References: <224606@nixpkgs.nixlore.dev> <224606.patch.32f10b45f845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224606#discussion_r1168332044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/wakatime-fish.nix b/pkgs/shells/fish/plugins/wakatime-fish.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "wakatime.fish";
> +    rev = "v${version}";
> +    hash = "sha256-t0b8jvkNU7agF0A8YkwQ57qGGqcYJF7l9eNr12j2ZQ0=";
> +  };
> +
> +  preFixup = ''
> +    substituteInPlace $out/share/fish/vendor_conf.d/wakatime.fish \
> +      --replace "if type -p wakatime" "if type -p ${lib.getExe wakatime}" \

We could patch out the entire detection.
