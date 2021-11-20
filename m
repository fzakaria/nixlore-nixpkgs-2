From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sat, 20 Nov 2021 22:13:24 +0000
Message-ID: <146784.rc753720315@nixpkgs.nixlore.dev>
In-Reply-To: <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753720315
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -322,6 +321,42 @@ buildStdenv.mkDerivation ({
> [...]
> +        dst="$dst/lib/debug/.build-id"
> +
> +        # Find executables and dynamic libraries.
> +        local i
> +        while IFS= read -r -d $'\0' i; do
> +            if ! isELF "$i"; then continue; fi
> +
> +            # Extract the Build ID. FIXME: there's probably a cleaner way.

```suggestion
            # Extract the build ID.
            # FIXME: There's probably a cleaner way.
```
