From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add linux-rt-5.15
Date: Fri, 06 Jan 2023 20:04:47 +0000
Message-ID: <204673.rc1063745998@nixpkgs.nixlore.dev>
In-Reply-To: <204673.patch.be5854b57b06@nixpkgs.nixlore.dev>
References: <204673@nixpkgs.nixlore.dev> <204673.patch.be5854b57b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204673#discussion_r1063745998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "5.15.86-rt56"; # updated by ./update-rt.sh
> +  branch = lib.versions.majorMinor version;
> +  kversion = builtins.elemAt (lib.splitString "-" version) 0;
> +in buildLinux (args // {
> +  inherit version;
> +
> +  # modDirVersion needs a patch number, change X.Y-rtZ to X.Y.0-rtZ.
> +  modDirVersion = if (builtins.match "[^.]*[.][^.]*-.*" version) == null then version

It would be cool if we could move the common code to a shared file.
