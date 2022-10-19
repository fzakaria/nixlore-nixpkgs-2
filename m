From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Wed, 19 Oct 2022 20:19:41 +0000
Message-ID: <196144.rc999897390@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc997994608@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc997994608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r999897390
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,11 +9,11 @@ in
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";
>    };
>  
>    patches = [

IIRC that patch was never required (I think the comment was only meant to explain why we're using `fmt_7` and not `fmt` (8.x)). Using libraries from Nixpkgs is usually preferred over using vendored libraries (as the ones from Nixpkgs are easier to override, review/verify, already compiled, etc.). However, using Nixpkgs/system libraries also has drawbacks (requires more effort to maintain and makes it more likely for the package to break if the Nixpkgs library is updated (etc.)). Looking at https://github.com/NixOS/nixpkgs/pull/131691#pullrequestreview-716033011 I wasn't too keen on this change anyway (likely mostly due to the higher maintenance effort) so I'd simply remove that part now that reverting that patch doesn't work anymore (you could check the source-code though to see if there's a flag for this now - if not and if they still vendor fmt 7 then we can also drop the dependency on `fmt_7`).
