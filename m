From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some optional features of the systemd package are not exposed as configurable options
Date: Fri, 17 Feb 2023 13:52:27 +0000
Message-ID: <216461.c1434681099@nixpkgs.nixlore.dev>
In-Reply-To: <216461@nixpkgs.nixlore.dev>
References: <216461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216461#issuecomment-1434681099
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! There already is a `systemdMinimal` and a `systemdStage`.

The former one is used as udev for many packages, and also to bootstrap the full `systemd` build itself itself (as cryptsetup needs `udev`/`systemd` during build).

The latter one is used to link stage1 things against.

I'd guess there won't be much objection to also expose these additional configuration knobs in the systemd package definition, and maybe also trim `systemdMinimal` further by setting these to false.

Would you be up to open a PR to propose these changes?
