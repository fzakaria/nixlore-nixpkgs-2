From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Tue, 19 Jan 2021 12:32:44 +0000
Message-ID: <103816.rc560143898@nixpkgs.nixlore.dev>
In-Reply-To: <103816.rc559725292@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev> <103816.rc559725292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#discussion_r560143898
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +    install -D vendor-reset.ko -t "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/misc/"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Linux kernel vendor specific hardware reset module";
> +    homepage = "https://github.com/gnif/vendor-reset";
> +    license = licenses.gpl2;

Ok, I'll change it. Now I see that gpl2 is a deprecated alias for gpl2Only.
