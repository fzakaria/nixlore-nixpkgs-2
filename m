From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, firefox-bin: 89.0 -> 89.0.1 [Moderate security fix]
Date: Wed, 16 Jun 2021 12:33:27 +0000
Message-ID: <127067.rc652643196@nixpkgs.nixlore.dev>
In-Reply-To: <127067.patch.044aab9fc26d@nixpkgs.nixlore.dev>
References: <127067@nixpkgs.nixlore.dev> <127067.patch.044aab9fc26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127067#discussion_r652643196
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
> @@ -26,7 +26,7 @@ in writeScript "update-${name}" ''
>    HOME=`mktemp -d`
>    export GNUPGHOME=`mktemp -d`
>  
> -  gpg --import ${./mozilla.asc}
> +  gpg --receive-keys 61B7B526D98F0353

Use fingerprint instead of keyid, as keyid is not a reliable way to identify keys.

```suggestion
  gpg --receive-keys 14F26682D0916CDD81E37B6D61B7B526D98F0353
```
