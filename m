From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 20:10:06 +0000
Message-ID: <140669.rc779106392@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779106392
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> [...]
> +        self.files = extract('Files', parser)
> +        self.network = extract('Network', parser)
> +
> +    def __profile_dir(self):
> +        return f"{PROFILE_BASE}/{self.name}"
> +
> +    def __nix_path(self):
> +        return path.realpath(f"{self.__profile_dir()}/system")

Would it not be useful to keep these as public functions, or even better public properties?
