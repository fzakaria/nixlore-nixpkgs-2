From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Sat, 24 Apr 2021 18:34:13 +0000
Message-ID: <120018.rc619693370@nixpkgs.nixlore.dev>
In-Reply-To: <120018.rc617167536@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.rc617167536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r619693370
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    src = fetchFromGitHub {
> -    owner  = "TheLocehiliosan";
> -    repo   = "yadm";
> -    rev    = version;
> -    sha256 = "128qlx8mp7h5ifapqqgsj3fwghn3q6x6ya0y33h5r7gnassd3njr";
> +    owner = "TheLocehiliosan";
> +    repo = "yadm";
> +    rev = "a4d39c75045bfca9277284ff0513eb022237a88e";

Ah, thanks I made this change because of user error on my part. The reason seems like a separate issue but I'll write it here in case my understanding is wrong.

I thought `rev` specified the version to download and `sha256` was a hash to check that the download was correct. For some reason, on my machine, if `rev = 3.1.0` and I keep the sha the same (for the 2.5 version) it will download the 2.5 source, and accept that source code as correct. If I switch the sha to the 3.1 sha, and keep everything else the same, it will download the 3.1 code and accept that. I thought I was going crazy, so I uninstalled the packages, ran `nix-collect-garbage` between builds and got the same behavior.

Anyway, I made this change because I assumed setting rev to a hash would fix this, but it doesn't. Going back to the version number since the behavior is the same.
