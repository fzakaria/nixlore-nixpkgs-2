From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Fri, 03 Sep 2021 16:22:22 +0000
Message-ID: <136605.rc702023431@nixpkgs.nixlore.dev>
In-Reply-To: <136605.patch.a851b4d20ee0@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev> <136605.patch.a851b4d20ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#discussion_r702023431
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -3,22 +3,25 @@
> [...]
>  sub updateFile {
>      my ($path, $contents, $perms) = @_;
> +    return if $is_dry;
>      write_file($path, { atomic => 1, binmode => ':utf8', perms => $perms // 0644 }, $contents) or die;
>  }
>  
> +sub nscdInvalidate {
> +    system("nscd --invalidate " . $_[0]) unless $is_dry;

Safer to pass arguments as a list

```suggestion
    system("nscd", "--invalidate ", $_[0]) unless $is_dry;
```
