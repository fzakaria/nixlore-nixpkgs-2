From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 19:49:20 +0000
Message-ID: <140669.rc779094534@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779094534
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> [...]
> +            try:
> +                profile_dir = setup_nixprofile(self.name)
> +            except FileExistsError:
> +                raise Exception(
> +                    f"Profile for {self.name} already exists! Perhaps some dirty state? Try removing with `remove'."
> +                )
> +        else:
> +            profile_dir = self.__profile_dir()

This conditional ensures that self.__profile_dir() exists, however setup_nixprofile is relied on to generate the same path as self.__profile_dir(). I think this could be simplified like so, and avoid a double declaration of the profile directory:

```suggestion
        profile_dir = self.__profile_dir()
        if not update:
            try:
                setup_nixprofile(profile_dir)
            except FileExistsError:
                raise Exception(
                    f"Profile for {self.name} already exists! Perhaps some dirty state? Try removing with `remove'."
                )
```

(Of course, setup_nixprofile would also need updating)
