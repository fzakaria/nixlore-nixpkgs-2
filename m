From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add recursiveCreateHome
Date: Sun, 15 Oct 2023 17:18:15 +0000
Message-ID: <256989.rc1359915240@nixpkgs.nixlore.dev>
In-Reply-To: <256989.rc1359781107@nixpkgs.nixlore.dev>
References: <256989@nixpkgs.nixlore.dev> <256989.rc1359781107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256989#discussion_r1359915240
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -235,7 +235,10 @@ sub parseUser {
>      # Ensure home directory incl. ownership and permissions.
>      if ($u->{createHome} and !$is_dry) {
>          make_path($u->{home}, { mode => oct($u->{homeMode}) }) if ! -e $u->{home};
> -        chown $u->{uid}, $u->{gid}, $u->{home};
> +        system("chown",

Yeah fair enough doing something like you wrote above and putting it in system.activationScripts is probably the better solution. I will close this PR.
