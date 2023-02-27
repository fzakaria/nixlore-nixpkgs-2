From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.16.0 -> 1.17.8
Date: Mon, 27 Feb 2023 06:26:20 +0000
Message-ID: <218039.c1445779747@nixpkgs.nixlore.dev>
In-Reply-To: <218039@nixpkgs.nixlore.dev>
References: <218039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218039#issuecomment-1445779747
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle : 
> _I think we've looked at these CVEs in the past and concluded that they're only "exploitable" by making an application call cairo in a weird way._

I found some references to these CVEs in vulnerability roundups: https://github.com/NixOS/nixpkgs/issues?q=CVE-2019-6462, but those issues seem to have been closed with no action.

@vcunat :
> _I believe that cairo uses the scheme that odd minor numbers are not meant for general use. You can confirm it by looking at formulations in your link or green color in https://repology.org/project/cairo/versions_

True, that seems to be the case also based on https://gitlab.freedesktop.org/cairo/cairo/-/blob/master/NEWS. Although, there hasn't been a new 'stable' cairo release since 2018-10-19 which was when 1.16.0 was released. Few projects seem to be using the cairo 'snapshot' releases:

```
curl -s https://repology.org/api/v1/project/cairo | jq -c '.[] | select( .version == "1.17.8" ) | .repo' | sort | uniq

"alpine_edge"
"arch"
"archlinuxarm_aarch64"
"archlinuxarm_armv7h"
"artix"
"aur"
"crux_37"
"exherbo"
"fedora_rawhide"
"kaos"
"manjaro_stable"
"manjaro_testing"
"manjaro_unstable"
"msys2_mingw"
"openbsd"
"openmandriva_cooker"
"parabola"
"termux"
"wikidata"
```
While most projects available in repology are still on 1.16.0.

If these CVEs have been discussed earlier and concluded to be non-issue, then I think we can close this PR.
