From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Mon, 10 May 2021 23:34:02 +0000
Message-ID: <122442.rc629747878@nixpkgs.nixlore.dev>
In-Reply-To: <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev> <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#discussion_r629747878
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -13,27 +13,25 @@
> [...]
> -    substituteInPlace src/ansiblelint/file_utils.py \
> -      --replace 'raise RuntimeError("Unable to determine file type for %s" % pathex)' 'return "playbook"'
> -  '';
> -
>    buildInputs = [ python ];
>  
> -  propagatedBuildInputs = [ ansible enrich pyyaml rich ruamel-yaml wcmatch ];
> +  propagatedBuildInputs = [ ansible enrich pyyaml rich ruamel-yaml wcmatch tenacity flaky yamllint ];

Bonus points: My recommendation would be to list one dependency per line, so diffs and merges are easier to parse. Same goes for pretty much any list!
