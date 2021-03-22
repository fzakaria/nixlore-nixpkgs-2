From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] greetd: init at 0.7.0
Date: Mon, 22 Mar 2021 00:34:32 +0000
Message-ID: <102242.rc598365519@nixpkgs.nixlore.dev>
In-Reply-To: <102242.patch.90813f399b50@nixpkgs.nixlore.dev>
References: <102242@nixpkgs.nixlore.dev> <102242.patch.90813f399b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102242#discussion_r598365519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/greetd/default.nix b/pkgs/os-specific/linux/greetd/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [
> +    pam
> +  ];
> +
> +  postInstall = ''
> +    for f in man/*; do
> +      scdoc < "$f" > "$(sed 's/-\([0-9]\)\.scd$/.\1/' <<< "$f")"
> +      rm -f "$f"

```suggestion
      rm "$f"
```
