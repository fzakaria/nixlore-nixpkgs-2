From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 6.0.6
Date: Sat, 12 Nov 2022 03:24:56 +0000
Message-ID: <200379.rc1020667854@nixpkgs.nixlore.dev>
In-Reply-To: <200379.patch.c07267b222d0@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev> <200379.patch.c07267b222d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379#discussion_r1020667854
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  postPatch = ''
> +    # Change default sqlite database path to absolute path since symlinks are
> +    # not followed by crater/lavarel
> +    substituteInPlace crater/app/Http/Controllers/V1/Installation/DatabaseConfigurationController.php \

Looks right to me 👍

We need to cover a few other paths too though, don't we? Maybe we need to replace [this](https://github.com/crater-invoice/crater/blob/889d22d92c9cca9234d079b354c0af75be84aab2/config/filesystems.php#L48) line with something like `${cfg.dataDir}`?
