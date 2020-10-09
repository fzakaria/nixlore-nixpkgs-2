From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey: drop from all-packages, add to aliases
Date: Fri, 09 Oct 2020 16:16:35 +0000
Message-ID: <100089.rc502537592@nixpkgs.nixlore.dev>
In-Reply-To: <100089.patch.556ad0d6a89f@nixpkgs.nixlore.dev>
References: <100089@nixpkgs.nixlore.dev> <100089.patch.556ad0d6a89f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100089#discussion_r502537592
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -661,6 +661,8 @@ mapAliases ({
>    youtubeDL = youtube-dl;  # added 2014-10-26
>    zdfmediathk = mediathekview; # added 2019-01-19
>    gnome_user_docs = gnome-user-docs; # added 2019-11-20
> +  # spidermonkey is not ABI upwards-ompatible, so only allow this for nix-shell
> +  spidermonkey = spidermonkey_78; # added 2020-10-09

A brief note that aliases.nix are enabled by default for users of nixpkgs, and their use is only prohibited from within nixpkgs itself. In other words, `nix-shell` isn't really the determining factor here.
