From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 12:34:49 +0000
Message-ID: <170346.rc859743342@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc859731838@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc859731838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859743342
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps-hook.py b/pkgs/development/interpreters/python/hooks/fix-python-deps-hook.py
> @@ -0,0 +1,59 @@
> [...]
> +from glob import iglob
> +from shutil import copyfile
> +from tempfile import NamedTemporaryFile
> +
> +import requirements
> +
> +
> +requirements_txts = iglob(os.environ.get("requirementsTxt", "requirements*.txt"))

> It should be safe to do, so why not?

I fear this may end up patching way more things than people expect. But yeah, maybe it is not something that we should care too much.

> Also I didn't check the code but do we error if we do not find the dependency?

No, but yeah, this looks like a good idea actually.
