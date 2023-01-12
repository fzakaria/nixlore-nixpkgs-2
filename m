From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Thu, 12 Jan 2023 22:55:23 +0000
Message-ID: <209099.rc1068748647@nixpkgs.nixlore.dev>
In-Reply-To: <209099@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1068748647
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.nix b/lib/path/tests/prop.nix
> @@ -8,27 +8,37 @@
> [...]
> +  pretty = lib.generators.toPretty { multiline = false; };
> +
> +  # read the list of strings from the given directory structure
> +  lists = map (name:
> +    map (name':
> +      builtins.readFile (dir + "/${name}/${name'}")
> +    ) (builtins.attrNames (builtins.readDir (dir + "/${name}")))
> +  ) (builtins.attrNames (builtins.readDir dir));

`inherit (builtins) readFile readDir attrNames`?
