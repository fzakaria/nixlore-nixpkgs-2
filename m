From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: mark as insecure
Date: Sat, 30 Jan 2021 09:48:31 +0000
Message-ID: <111218.rc567224853@nixpkgs.nixlore.dev>
In-Reply-To: <111218.patch.a03847e69695@nixpkgs.nixlore.dev>
References: <111218@nixpkgs.nixlore.dev> <111218.patch.a03847e69695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111218#discussion_r567224853
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/limesurvey/default.nix b/pkgs/servers/limesurvey/default.nix
> @@ -37,5 +37,9 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.limesurvey.org";
>      maintainers = with maintainers; [offline];
>      platforms = with platforms; unix;
> +    knownVulnerabilities = [
> +      "CVE-2020-11455"
> +      "CVE-2020-11456"

I am not against marking this package as insecure, but I am not clear on whether:

* These particlar CVEs are not fixed in the version that we currently have; our current version seems to be from the LTS branch after these CVEs;
* or whether the CVE bounds of Repology are too greedy (since they mark every version <= 4.1.11 vulnerable).

We should not put CVEs in this attribute that the current version is not vulnerable to.
