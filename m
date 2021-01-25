From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 11:41:00 +0000
Message-ID: <110405.rc563659376@nixpkgs.nixlore.dev>
In-Reply-To: <110405.patch.1b6050092997@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.patch.1b6050092997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r563659376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -1,47 +1,100 @@
> [...]
>    # as the host-bzip2 will be in the path.
> -  nativeBuildInputs = [ m4 bison flex gettext bzip2 ];
> -  buildInputs = [ zlib bzip2 xz ]
> -    ++ lib.optional stdenv.hostPlatform.isMusl argp-standalone;
> +  nativeBuildInputs = [ m4 bison flex gettext bzip2 ]
> +    ++ lib.optional stdenv.hostPlatform.isMusl [ pkg-config autoreconfHook ];
> +  buildInputs = [ zlib bzip2 xz ] ++ lib.optional stdenv.hostPlatform.isMusl [
> +    argp-standalone

```suggestion
  buildInputs = [ zlib bzip2 xz ]
    ++ lib.optional stdenv.hostPlatform.isMusl [
    argp-standalone
```
