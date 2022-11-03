From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Thu, 03 Nov 2022 17:30:35 +0000
Message-ID: <196144.rc1013214472@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc1003646721@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc1003646721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r1013214472
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,11 +9,11 @@ in
> [...]
>    pname = "android-tools";
> -  version = "31.0.3p1";
> +  version = "33.0.3";
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";

Indeed. `fakeSha256` isn't outputting anything. Nix itself is. `fakeSha256` is just an unique value that no other derivation/store-path hashes to.

Older versions of Nix would indeed output sha256 hashes, but recent versions of Nix output SRI hashes, regardless of what was defined in the derivation. SRI hashes are a good thing (makes it clear in Nix's output that it is indeed a sha256 and not a sha512 hash), but the switch from sha256 to SRI is indeed confusing.

> So that's why I came up using this value/format. To mix it up like using sha256 = lib.fakeHash sound really wrong and I could see a benefits for newer users to technically disallowing it.

Yes, that totally makes sense how you came up with the value. I'll look into writing a RFC for this. Seems like an often-used feature that is very confusing for new users.
