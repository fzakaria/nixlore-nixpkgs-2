From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpsd:_3.21_=E2=86=92_3.22?=
Date: Fri, 26 Feb 2021 08:08:02 +0000
Message-ID: <114394.rc583452693@nixpkgs.nixlore.dev>
In-Reply-To: <114394.rc583438771@nixpkgs.nixlore.dev>
References: <114394@nixpkgs.nixlore.dev> <114394.rc583438771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114394#discussion_r583452693
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
> @@ -104,7 +101,8 @@ stdenv.mkDerivation rec {
>        diagnostic monitoring and profiling of receivers and feeding
>        location-aware applications GPS/AIS logs for diagnostic purposes.
>      '';
> -    homepage = "http://catb.org/gpsd/";
> +    homepage = "https://gpsd.gitlab.io/gpsd/index.html";
> +    changelog = "https://gitlab.com/gpsd/gpsd/-/blob/release-${version}/NEWS";

I don't know about such tooling, but it's quite useful for human as well to quickly check what is changed, moreover it's not always that easy to find where is an official changelog.

It described here https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes:

>  **changelog**
> 
>  A link or a list of links to the location of Changelog for a package. A link may use expansion to refer to the correct changelog version. Example: "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}"

But it's not so widely used so far in nixpkgs:
```
$  grep --include=\*.nix -rnw nixpkgs/ -e "changelog =" | wc -l
304
```
