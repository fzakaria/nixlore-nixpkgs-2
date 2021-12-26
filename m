From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrent7z: init at 1.3
Date: Sun, 26 Dec 2021 19:33:33 +0000
Message-ID: <152228.rc775277688@nixpkgs.nixlore.dev>
In-Reply-To: <152228.rc775269014@nixpkgs.nixlore.dev>
References: <152228@nixpkgs.nixlore.dev> <152228.rc775269014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152228#discussion_r775277688
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/torrent7z/default.nix b/pkgs/tools/archivers/torrent7z/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "torrent7z";
> +  version = "1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "BubblesInTheTub";
> +    repo = pname;
> +    rev = "c982324b0af6094e7e28b106f50cb8bbec70d227";

If it's a newer commit we usually try to use `unstable-yyyy-mm-dd` format for the version. It's confusing for the user if software claims to be version 1.3 but in reality newer commits might have more features, breaking changes, and/or a different UX.


I think it would be ok if the commits in between the commit and the tag only fix compilation, but adding a comment then would be appreciated.

Alternatively only fetching the patch (the url of the commit on github with .patch appended) that fixes compilation and then adding it to the patches attribute will work. That assumes the patch will apply without the other commit that happened in between
