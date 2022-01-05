From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 19:07:13 +0000
Message-ID: <140669.rc779069683@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779069683
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> [...]
> +        trace_arg = None if not show_trace else "--show-trace"
> +        args = [
> +            "nix-env", "-p", f"{profile_dir}/system", "--arg", "config", nix_expr,
> +            "-f", eval_code, "--set", "--arg", "nixpkgs", "<nixpkgs>"
> +        ]
> +        if trace_arg is not None:
> +            args.append(trace_arg)
> +        run(args)

for me this doesnt seem to print output by default which meant I thought it hang.
