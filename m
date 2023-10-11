From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add recursiveCreateHome
Date: Wed, 11 Oct 2023 15:33:46 +0000
Message-ID: <256989.rc1355249143@nixpkgs.nixlore.dev>
In-Reply-To: <256989.patch.c94fe025912a@nixpkgs.nixlore.dev>
References: <256989@nixpkgs.nixlore.dev> <256989.patch.c94fe025912a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256989#discussion_r1355249143
X-GitHub-Login: stigtsp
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

Although unlikely to fail, it is missing some checking of exit code, and having two ways of doing chown seems unnecessary imho.




Suggestion:

```suggestion
        system( "chown", 
                ($u->{recursiveCreateHome} ? "-R" : ()),
                "$u->{uid}:$u->{gid}", 
                $u->{home} ) == 0 || die "Unable to chown $u->{home}: $!";
```

(Replace `die` with `warn` if this error doesnt need to be fatal)
