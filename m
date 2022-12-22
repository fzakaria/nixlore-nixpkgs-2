From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:12:55 +0000
Message-ID: <207188.rc1055854494@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.b29c7906f8a0@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.b29c7906f8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854494
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emborg/default.nix b/pkgs/development/python-modules/emborg/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +
> +  # this patch fixes a whitespace issue in the message that a test is expecting
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/jpetrucciani/emborg/commit/afac6d1ddcecdb4bddbec87b6c8eed4cfbf4ebf9.diff";

This should point to the upstream commit, not a commit in a fork. 

```suggestion
  patches = [
    (fetchpatch {
        # this patch fixes a whitespace issue in the message that a test is expecting, https://github.com/KenKundert/emborg/pull/67
      url = "https://github.com/KenKundert/emborg/commit/afac6d1ddcecdb4bddbec87b6c8eed4cfbf4ebf9.diff";
```
