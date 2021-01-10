From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 10 Jan 2021 15:46:07 +0000
Message-ID: <92708.rc554585172@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r554585172
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,48 +1,39 @@
> [...]
> -  name = "freeimage-3.18.0";
> +  pname = "freeimage";
> +  version = "unstable-2020-07-04";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/freeimage/FreeImage3180.zip";
> -    sha256 = "1z9qwi9mlq69d5jipr3v2jika2g0kszqdzilggm99nls5xl7j4zl";
> +  src = fetchzip {

It appears that sourceforge purges generated snapshots from cache after some time. Trying to download this today resulted in:
```
  trying https://sourceforge.net/code-snapshots/svn/f/fr/freeimage/svn/freeimage-svn-r1859.zip
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
```
I had to go to the svn gui at https://sourceforge.net/p/freeimage/svn/HEAD/tree/ and click "Download Snapshot" to make that link valid again.

Overall I suppose we can't trust sourceforge's snapshots to be reproducible. Since you used `fetchzip` instead of `fetchurl` this would not be cached on tarballs.nixos.org. I would suggest switching to `fetchsvn`:
```suggestion
  src = fetchsvn {
    url = "svn://svn.code.sf.net/p/freeimage/svn/";
    rev = "1859";
    sha256 = "1d94935aqbkb994nqkw7m8xcynyz9rm6k7k59igrbjak8b63qpi6";
  }
```
