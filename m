From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: add tests
Date: Fri, 05 Aug 2022 05:35:40 +0000
Message-ID: <185173.rc938458433@nixpkgs.nixlore.dev>
In-Reply-To: <185173.patch.301f549df961@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev> <185173.patch.301f549df961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173#discussion_r938458433
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -73,6 +73,26 @@ stdenv.mkDerivation rec {
> [...]
> +  echo "================= Running built tests ================="
> +  set -x
> +  ./xmpp-vala-test
> +  TEST1=$?
> +  ./signal-protocol-vala-test
> +  TEST2=$?
> +  set +x
> +  if [ $TEST1 != 0 ] && [ $TEST2 != 0 ]; then

Should this `&&` be a `||`?
