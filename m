From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Replace uses of `replace-literal` with `replace-secret` to avoid leaking secrets
Date: Thu, 13 May 2021 18:39:37 +0000
Message-ID: <121708.rc632022297@nixpkgs.nixlore.dev>
In-Reply-To: <121708.rc628716895@nixpkgs.nixlore.dev>
References: <121708@nixpkgs.nixlore.dev> <121708.rc628716895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121708#discussion_r632022297
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-secret/replace-secret.py b/pkgs/build-support/replace-secret/replace-secret.py
> @@ -0,0 +1,26 @@
> [...]
> +    Since the secret is read from a file, it won't be leaked through
> +    '/proc/<pid>/cmdline', unlike when 'sed' or 'replace' is used.
> +
> +    """
> +    with open(secret_filename) as sf, open(filename, 'r+') as f:
> +        old = f.read()
> +        secret = sf.read()
> +        while secret[-1] == '\n':

Yeah, that works. :) It strips from the front too, but that's probably not an issue.
