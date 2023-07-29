From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,ungoogled-chromium: fix ofborg maintainer pings
Date: Sat, 29 Jul 2023 16:14:41 +0000
Message-ID: <245762.rc1278317698@nixpkgs.nixlore.dev>
In-Reply-To: <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
References: <245762@nixpkgs.nixlore.dev> <245762.patch.68c59791fb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245762#discussion_r1278317698
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -23,16 +23,24 @@
> [...]
> +    return json.loads(out)
>  
> +def save_dict_as_nix(path, input):
> +    """Saves the given dict/JSON as nix file."""
> +    json_string = json.dumps(input)
> +    nix = subprocess.check_output(['nix-instantiate', '--eval', '--expr', '{ json }: builtins.fromJSON json', '--argstr', 'json', json_string])
> +    formatted = subprocess.check_output(['nixfmt'], input=nix)
> +    print(formatted)

This is probably a leftover from debugging, right?
