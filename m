From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-colors: init at 3.0.1
Date: Wed, 25 Aug 2021 21:39:35 +0000
Message-ID: <129972.rc696132524@nixpkgs.nixlore.dev>
In-Reply-To: <129972.rc669209836@nixpkgs.nixlore.dev>
References: <129972@nixpkgs.nixlore.dev> <129972.rc669209836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129972#discussion_r696132524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-colors/default.nix b/pkgs/applications/misc/terminal-colors/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ''
> +      sed -r -i "3s/([0-9.]+)/$pname - \1\\n/" ./$pname
> +    ''
> +    # Upstream shebang uses /usr/bin/env, which is not present in Nix
> +    # sandbox, so we need to patch it before running help2man, otherwise
> +    # it would fail with "no such file or directory".
> +    + ''
> +      patchShebangs .

I didn't mean to add a comment, I meant to be more specific than ``.``. List individual files or directories with many files that need patching.
