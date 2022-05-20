From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Fri, 20 May 2022 08:18:03 +0000
Message-ID: <168168.rc877870683@nixpkgs.nixlore.dev>
In-Reply-To: <168168.patch.572ff94f55b8@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.patch.572ff94f55b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r877870683
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -226,7 +226,7 @@ sub parseUser {
>      if ($u->{createHome}) {

```suggestion
    if ($u->{createHome} and !$is_dry) {
```
(and then remove the check in the line below)
