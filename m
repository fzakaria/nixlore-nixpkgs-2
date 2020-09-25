From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: /etc/shadow owned by root:shadow
Date: Fri, 25 Sep 2020 16:39:41 +0000
Message-ID: <98676.rc495106670@nixpkgs.nixlore.dev>
In-Reply-To: <98676.rc494835429@nixpkgs.nixlore.dev>
References: <98676@nixpkgs.nixlore.dev> <98676.rc494835429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98676#discussion_r495106670
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -281,6 +281,11 @@ sub parseUser {
>  }
>  
>  updateFile("/etc/shadow", \@shadowNew, 0600);
> +{
> +    my $uid = getpwnam "root";
> +    my $gid = getgrnam "shadow";
> +    chown $uid, $gid, "/etc/shadow";

Done, thanks.

![image](https://user-images.githubusercontent.com/28582702/94293357-fbf73d80-ff12-11ea-9a8b-3b81f7786526.png)
