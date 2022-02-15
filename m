From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libgit2: 1.3.0 -> 1.4.0
Date: Tue, 15 Feb 2022 18:24:05 +0000
Message-ID: <160149.rc807165829@nixpkgs.nixlore.dev>
In-Reply-To: <160149.patch.fca1c9165c7a@nixpkgs.nixlore.dev>
References: <160149@nixpkgs.nixlore.dev> <160149.patch.fca1c9165c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160149#discussion_r807165829
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;
> +
> +  doCheck = false; # hangs. or very expensive?
> +
> +  meta = {
> +    description = "Linkable library implementation of Git that you can use in your application";
> +    homepage = "https://libgit2.org/";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Only;
```

In order to use non-deprecated SPDX 3.0 license identifier
