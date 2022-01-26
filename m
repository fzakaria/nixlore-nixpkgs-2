From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: use sri-hash
Date: Wed, 26 Jan 2022 09:27:18 +0000
Message-ID: <156804.rc792448074@nixpkgs.nixlore.dev>
In-Reply-To: <156804.patch.47c82c04aec0@nixpkgs.nixlore.dev>
References: <156804@nixpkgs.nixlore.dev> <156804.patch.47c82c04aec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156804#discussion_r792448074
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -340,13 +340,14 @@ def _update_package(path, target):
>          raise ValueError("no file available for {}.".format(pname))
>  
>      text = _replace_value('version', new_version, text)
> +    # hashes from pypi are 16-bit encoded sha256's, need translate to an sri hash if used with "hash"
> +    # this is the default format for nix since 2.4
> +    sri_hash = subprocess.check_output(["nix", "hash", "to-sri", "--type", "sha256", new_sha256]).decode('utf-8').strip()

```suggestion
    try:
        sri_hash = subprocess.check_output(["nix", "hash", "to-sri", "--type", "sha256", new_sha256]).decode('utf-8').strip()
    except subprocess.CalledProcessError:
        # nix<2.4 compat
        sri_hash = subprocess.check_output(["nix", "to-sri", "--type", "sha256", new_sha256]).decode('utf-8').strip()
        
```
```
❯ nix hash
error: 'hash' is not a recognised command
❯ nix to-sri --help
Usage: nix to-sri <FLAGS>... <STRINGS>...

Summary: convert a hash to SRI representation.

Flags:
      --type <TYPE>  hash algorithm ('md5', 'sha1', 'sha256', or 'sha512')

Note: this program is EXPERIMENTAL and subject to change.
```
