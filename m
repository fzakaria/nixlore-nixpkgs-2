From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.38.4 -> 1.40.0
Date: Sat, 10 Sep 2022 13:54:21 +0000
Message-ID: <187181.rc967656329@nixpkgs.nixlore.dev>
In-Reply-To: <187181.patch.2d2be9665957@nixpkgs.nixlore.dev>
References: <187181@nixpkgs.nixlore.dev> <187181.patch.2d2be9665957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187181#discussion_r967656329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/fix-paths.patch b/pkgs/tools/networking/networkmanager/fix-paths.patch
> @@ -78,22 +78,12 @@ index bebc53a851..93710455d5 100644
> [...]
> +index 7ad5bee509..f82063afa8 100644
>  --- a/src/libnmc-base/nm-vpn-helpers.c
>  +++ b/src/libnmc-base/nm-vpn-helpers.c
> -@@ -198,25 +198,8 @@ nm_vpn_openconnect_authenticate_helper(const char *host,
> -     gs_free const char **output_v = NULL;
> -     const char *const   *iter;
> -     const char          *path;
> --    const char *const    DEFAULT_PATHS[] = {

Should not we still remove this variable? It would make it easier to detect if another use of it is added.
