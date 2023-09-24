From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add recursiveCreateHome
Date: Sun, 24 Sep 2023 09:20:28 +0000
Message-ID: <256989.rc1335150755@nixpkgs.nixlore.dev>
In-Reply-To: <256989.rc1335092073@nixpkgs.nixlore.dev>
References: <256989@nixpkgs.nixlore.dev> <256989.rc1335092073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256989#discussion_r1335150755
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -235,7 +235,11 @@ sub parseUser {
>      # Ensure home directory incl. ownership and permissions.
>      if ($u->{createHome} and !$is_dry) {
>          make_path($u->{home}, { mode => oct($u->{homeMode}) }) if ! -e $u->{home};
> -        chown $u->{uid}, $u->{gid}, $u->{home};
> +        if ($u->{recursiveCreateHome}) {
> +            chown -r $u->{uid}, $u->{gid}, $u->{home};

yeah It seems like that's the case (god I fucking hate perl I knew touching it was a mistake) 
do I have to do anything special to get the gnu core utils binary into the path that perl system reads from?
I'm also a bit buffeld by the fact that the nixos test didn't catch it because I would have expected the perl thing to just fail when recursiveCreateHome is set to true but what do I know and maybe the script has some error handling.
