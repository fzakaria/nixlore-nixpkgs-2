From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/users-groups:_Use_user_name_not_attribute?= =?utf-8?q?_name_for_/etc/profiles/=E2=80=A6?=
Date: Fri, 10 Jul 2020 17:30:41 +0000
Message-ID: <89951.c656794651@nixpkgs.nixlore.dev>
In-Reply-To: <89951@nixpkgs.nixlore.dev>
References: <89951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89951#issuecomment-656794651
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As above, the `users.users.<name>.name` is set on https://github.com/NixOS/nixpkgs/blob/c0fed202c43ae1091f0d0d8ec9678bdbabde02e6/nixos/modules/config/users-groups.nix#L282-L286

and for `users.groups.<name>.name` similarly
https://github.com/NixOS/nixpkgs/blob/c0fed202c43ae1091f0d0d8ec9678bdbabde02e6/nixos/modules/config/users-groups.nix#L338-L340

The `users.users.<name>.name` is already used in these places:
* For the home directory (this is just a bit below where `users.users.<name>.name` default is set).
  https://github.com/NixOS/nixpkgs/blob/c0fed202c43ae1091f0d0d8ec9678bdbabde02e6/nixos/modules/config/users-groups.nix#L287-L293

* In `subuidFile` and `subgidFile`, the `attrValues` are passed as `user` to the `mkSub[gu]idEntry`, and then it uses `user.name` (and only the `.name` from `users`). (If it were consistent prior to this commit, it would have used `attrNames`.)
  https://github.com/NixOS/nixpkgs/blob/c0fed202c43ae1091f0d0d8ec9678bdbabde02e6/nixos/modules/config/users-groups.nix#L378-L388

* In here, both for the `inherit`, and in the `groups.members`.
  https://github.com/NixOS/nixpkgs/blob/c0fed202c43ae1091f0d0d8ec9678bdbabde02e6/nixos/modules/config/users-groups.nix#L403-L418
