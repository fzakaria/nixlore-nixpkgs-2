From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: unstable-2021-09-01 -> 7.2.2
Date: Thu, 28 Oct 2021 21:36:34 +0000
Message-ID: <143413.rc738792305@nixpkgs.nixlore.dev>
In-Reply-To: <143413.rc738598190@nixpkgs.nixlore.dev>
References: <143413@nixpkgs.nixlore.dev> <143413.rc738598190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143413#discussion_r738792305
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -139,6 +145,8 @@ stdenv.mkDerivation rec {
>        --development \
>        --composition /dev/null \
>        --output ${toString ./node-packages.nix}
> +
> +    sed -i "s/version = \".*\";$/version = \"$VERSION\";/" pkgs/tools/audio/botamusique/default.nix

I've had a look at the `update-source-version` code. They do use a `sed` command internally to do the replacement. Interestingly enough, the code matches on the old content of the string instead of the old attribute. I think this is a good idea, because it reduces the probability of things going wrong.

But you are right, update scripts that break are one of your lesser concerns, so merging as is would be fine by me.
