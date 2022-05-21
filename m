From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Sat, 21 May 2022 08:34:57 +0000
Message-ID: <168168.rc878668492@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc877870217@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc877870217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r878668492
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -226,7 +226,7 @@ sub parseUser {
>      if ($u->{createHome}) {
>          make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home} and ! $is_dry;

Note that this is so today. I only changed line 229. It may be that the author didn't like setting the permission before setting the correct uid and gid. I didn't change because I do not know if there is any other good reason for doing so.
