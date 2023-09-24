From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add recursiveCreateHome
Date: Sun, 24 Sep 2023 02:45:54 +0000
Message-ID: <256989.rc1335092073@nixpkgs.nixlore.dev>
In-Reply-To: <256989.patch.c94fe025912a@nixpkgs.nixlore.dev>
References: <256989@nixpkgs.nixlore.dev> <256989.patch.c94fe025912a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256989#discussion_r1335092073
X-GitHub-Login: Mic92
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

I don't think this is valid perl code. Here the documentation for the chown function: https://perldoc.perl.org/functions/chown
