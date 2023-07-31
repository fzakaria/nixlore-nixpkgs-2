From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,ungoogled-chromium: fix ofborg maintainer pings
Date: Mon, 31 Jul 2023 07:24:20 +0000
Message-ID: <245762.rc1278886032@nixpkgs.nixlore.dev>
In-Reply-To: <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
References: <245762@nixpkgs.nixlore.dev> <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245762#discussion_r1278886032
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -23,16 +23,23 @@
> [...]
> +    """Loads the given nix file as JSON."""
> +    out = subprocess.check_output(['nix-instantiate', '--eval', '--strict', '--json', path])
> +    return json.loads(out)
>  
> +def save_dict_as_nix(path, input):
> +    """Saves the given dict/JSON as nix file."""
> +    json_string = json.dumps(input)
> +    nix = subprocess.check_output(['nix-instantiate', '--eval', '--expr', '{ json }: builtins.fromJSON json', '--argstr', 'json', json_string])

Do you know if the order of the keys is preserved?
