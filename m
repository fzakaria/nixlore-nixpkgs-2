From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipgrep: 1.0 -> 1.0.1
Date: Sun, 13 Sep 2020 20:12:36 +0000
Message-ID: <97903.rc487572112@nixpkgs.nixlore.dev>
In-Reply-To: <97903.rc487546079@nixpkgs.nixlore.dev>
References: <97903@nixpkgs.nixlore.dev> <97903.rc487546079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97903#discussion_r487572112
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipgrep/default.nix b/pkgs/tools/networking/ipgrep/default.nix
> @@ -1,23 +1,25 @@
> [...]
> +  disabled = python3Packages.isPy27;
> +
>    src = fetchFromGitHub {
>      owner = "jedisct1";
>      repo = pname;
>      rev = version;
> -    sha256 = "1qaxvbqdalvz05aplhhrg7s4h7yx4clbfd50k46bgavhgcqqv8n3";
> +    hash = "sha256:02z5b5slalza27m5gyqsksrzkv0b5284dld056xbxy0cai85rf1n";

I'd missed that. I typically use the output of the build command:

trying https://github.com/jedisct1/ipgrep/archive/1.0.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122  100   122    0     0    500      0 --:--:-- --:--:-- --:--:--   502
100  3554    0  3554    0     0   7194      0 --:--:-- --:--:-- --:--:--  7194
unpacking source archive /build/1.0.1.tar.gz
hash mismatch in fixed-output derivation '/nix/store/7011gnrnxk9zbwq0n1agnijn9jijsw4p-source':
  wanted: sha256:147h11szscb11zg0862gdpx9xr02jp1v9j02dmbwzzmgddvz8p5b
  got:    sha256:02z5b5slalza27m5gyqsksrzkv0b5284dld056xbxy0cai85rf1n

Maybe it would be an idea to print the value of the hash in sri format here too?
