From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Replace uses of `replace-literal` with `replace-secret` to avoid leaking secrets
Date: Tue, 04 May 2021 17:03:41 +0000
Message-ID: <121708.rc625953747@nixpkgs.nixlore.dev>
In-Reply-To: <121708.rc625893661@nixpkgs.nixlore.dev>
References: <121708@nixpkgs.nixlore.dev> <121708.rc625893661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121708#discussion_r625953747
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-secret/replace-secret.py b/pkgs/build-support/replace-secret/replace-secret.py
> @@ -0,0 +1,26 @@
> [...]
> +def replace(string_to_replace, secret_filename, filename):
> +    """Replace a string in one file with a secret from a second file.
> +
> +    Since the secret is read from a file, it won't be leaked through
> +    '/proc/<pid>/cmdline', unlike when 'sed' or 'replace' is used.
> +
> +    """
> +    with open(secret_filename) as sf, open(filename, 'r+') as f:

It does the replacement in-place, so the file's permissions are retained. I guess it could force the permissions to something restrictive, but this feels like a surprising behavior..
