From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Replace uses of `replace-literal` with `replace-secret` to avoid leaking secrets
Date: Tue, 04 May 2021 15:42:59 +0000
Message-ID: <121708.rc625893661@nixpkgs.nixlore.dev>
In-Reply-To: <121708.patch.27f8f6956a1f@nixpkgs.nixlore.dev>
References: <121708@nixpkgs.nixlore.dev> <121708.patch.27f8f6956a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121708#discussion_r625893661
X-GitHub-Login: grahamc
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

Should this set a umask or something?
