From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sat, 28 Nov 2020 10:23:57 +0000
Message-ID: <104658.rc532023394@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc532011216@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc532011216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r532023394
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -0,0 +1,33 @@
> [...]
> +          '';
> +        };
> +      };
> +    };
> +
> +    config = mkIf (im.enabled == "fcitx5") {
> +      i18n.inputMethod.package = fcitx5Package;
> +

I've added the combined `/usr/share` directory to `XDG_DATA_DIRS` in the [wrapper](https://github.com/poscat0x04/nixpkgs/blob/9647e8ccc4a332a54541a9200f2cbf00ea021a16/pkgs/tools/inputmethods/fcitx5/wrapper.nix#L10-L13). It seems to be working with `fcitx5-rime`. Not sure if `FCITX_ADDON_DIRS` is also needed.
