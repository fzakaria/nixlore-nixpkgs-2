From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Mon, 23 May 2022 05:48:40 +0000
Message-ID: <168168.rc879044308@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc878742631@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc878742631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r879044308
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -223,10 +223,9 @@ sub parseUser {
> [...]
>  
>      # Ensure home directory incl. ownership and permissions.
> -    if ($u->{createHome}) {
> -        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home} and ! $is_dry;
> +    if ($u->{createHome} and !$is_dry) {
> +        make_path($u->{home}, { mode => oct($u->{homeMode}) }) if ! -e $u->{home};
>          chown $u->{uid}, $u->{gid}, $u->{home};
> -        chmod 0700, $u->{home};

Good catch! I've re-added the line.
