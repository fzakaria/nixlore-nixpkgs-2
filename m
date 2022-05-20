From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Fri, 20 May 2022 08:17:32 +0000
Message-ID: <168168.rc877870217@nixpkgs.nixlore.dev>
In-Reply-To: <168168.patch.572ff94f55b8@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.patch.572ff94f55b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r877870217
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -226,7 +226,7 @@ sub parseUser {
>      if ($u->{createHome}) {
>          make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home} and ! $is_dry;

why not use the correct mode here as well? This way you don't set it twice to different modes
