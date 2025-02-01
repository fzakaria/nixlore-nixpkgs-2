From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Sat, 01 Feb 2025 17:21:35 +0000
Message-ID: <259584.rc1938310769@nixpkgs.nixlore.dev>
In-Reply-To: <259584.rc1923667623@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.rc1923667623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1938310769
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  postFixup = ''
> +    makeWrapperArgs+=(
> +      --chdir "$out/lib/sparrow-wifi/"
> +      --prefix PATH ':' "$program_PATH"
> +      --prefix PYTHONPATH ':' "$program_PYTHONPATH"

I would try: `ln -s "$out"/lib/sparrow-wifi/sparrowwifiagent.py "$out"/bin/sparrowwifiagent`
After adding `(python3.withPackages (ps: dependencies))` to `buildInputs`. That way the scripts will have the right shebang, hopefully.
