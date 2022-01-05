From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 18:40:21 +0000
Message-ID: <140669.rc779053163@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779053163
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> [...]
> +        else:
> +            profile_dir = self.__profile_dir()
> +
> +        eval_code = getenv('NIXOS_NSPAWN_EVAL', '@eval@')
> +        trace_arg = None if not show_trace else "--show-trace"
> +        args = [
> +            "nix-env", "-p", f"{profile_dir}/system", "--arg", "config", nix_expr,
> +            "-f", eval_code, "--set", "--arg", "nixpkgs", "<nixpkgs>"

doesn't seem to work on flake based systems. I got it to work in the end with
```
sudo env "NIX_PATH=nixpkgs=/etc/nixos/nixpkgs" nixos-nspawn create name ./containers-next.nix
```
What is the recommended command?
