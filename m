From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Mon, 03 Jan 2022 12:53:16 +0000
Message-ID: <140669.rc777459139@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r777459139
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,510 @@
> [...]
> +                or (args.declarative and not self.is_imperative()))
> +
> +    def is_imperative(self):
> +        if 'X-Imperative' in self.exec:
> +            return self.exec['X-Imperative'][0] == '1'
> +        return False
> +
> +    def render(self):

In terms of being Pythonic, it would make more sense to call this `__str__`, or at least implement an `__str__` that calls it.
