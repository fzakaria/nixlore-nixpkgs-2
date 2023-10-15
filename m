From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add recursiveCreateHome
Date: Sun, 15 Oct 2023 04:24:20 +0000
Message-ID: <256989.rc1359757866@nixpkgs.nixlore.dev>
In-Reply-To: <256989.rc1355249143@nixpkgs.nixlore.dev>
References: <256989@nixpkgs.nixlore.dev> <256989.rc1355249143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256989#discussion_r1359757866
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -235,7 +235,11 @@ sub parseUser {
> [...]
>      if ($u->{createHome} and !$is_dry) {
>          make_path($u->{home}, { mode => oct($u->{homeMode}) }) if ! -e $u->{home};
> -        chown $u->{uid}, $u->{gid}, $u->{home};
> +        if ($u->{recursiveCreateHome}) {
> +            system("chown", "-R", "$u->{uid}:$u->{gid}", $u->{home});
> +        } else {
> +            chown $u->{uid}, $u->{gid}, $u->{home};
> +        }

Thank you for your review :heart: 
> and having two ways of doing chown seems unnecessary imho.

yeah that's fair enough.
> (Replace die with warn if this error doesnt need to be fatal)

Even if this was a fatal error I would still set this to warn because it happens in stage one of boot and other steps of the script include stuff like setting the user password, and I would want the user to still be able to login and read the error without having to boot into a rescue image.
