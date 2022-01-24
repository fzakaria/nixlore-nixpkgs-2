From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Mon, 24 Jan 2022 12:28:51 +0000
Message-ID: <156096.rc790695305@nixpkgs.nixlore.dev>
In-Reply-To: <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r790695305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -487,65 +516,104 @@ stdenv.mkDerivation {
> [...]
> +
> +      # { replacement, search, where } -> List[str]
> +      mkSubstitute = { replacement, search, where }:
> +        map (path: "substituteInPlace ${path} --replace '${search}' \"${replacement}\"") where;
> +      mkEnsureSubstituted = { replacement, search, where }:
> +        ''
> +          if [[ $(grep -r '${search}' | grep -v "${replacement}" | grep -Ev 'NEWS|^test/' | wc -l) -gt 0 ]]; then
> +            echo "Not all references to '${search}' have been replace. Found the following matches:"

```suggestion
            echo "Not all references to '${search}' have been replaced. Found the following matches:"
```
