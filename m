From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Sat, 24 Apr 2021 19:39:59 +0000
Message-ID: <120018.rc619700434@nixpkgs.nixlore.dev>
In-Reply-To: <120018.rc617167536@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.rc617167536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r619700434
X-GitHub-Login: abathur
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

@blargg Common snag. 

The rev does specify what version to download, but the store check is based on the hash. If you already have a build from that hash in your store, it'll use that copy. I usually just change a character in the hash to `0`, but I think you can also temporarily set it to `lib.fakeHash` or `lib.fakeSha256`
