From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/machine-info: init
Date: Sun, 17 Sep 2023 14:48:50 +0000
Message-ID: <253451.rc1328103337@nixpkgs.nixlore.dev>
In-Reply-To: <253451.patch.e1952fe609b4@nixpkgs.nixlore.dev>
References: <253451@nixpkgs.nixlore.dev> <253451.patch.e1952fe609b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253451#discussion_r1328103337
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/machine-info.nix b/nixos/modules/misc/machine-info.nix
> @@ -0,0 +1,83 @@
> [...]
> +      Specifies the hardware model. If unspecified, the hardware model set in
> +      DMI or [hwdb] will be used.
> +
> +      [hwdb]: https://www.freedesktop.org/software/systemd/man/hwdb.html
> +    '';
> +  };
> +
> +  config = lib.mkIf (text != "") {

I think it would be better to add an enable option instead. The `machine-info` file is completely optional. However, in the current implementation the whole text has to be evaluated first to find out that does need to be created. This adds more evaluation time (?) than just using a boolean option at this point.
