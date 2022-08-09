From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amd.sev: init
Date: Tue, 09 Aug 2022 07:39:14 +0000
Message-ID: <181079.rc941005101@nixpkgs.nixlore.dev>
In-Reply-To: <181079.rc929178699@nixpkgs.nixlore.dev>
References: <181079@nixpkgs.nixlore.dev> <181079.rc929178699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181079#discussion_r941005101
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/amd-sev.nix b/nixos/modules/hardware/cpu/amd-sev.nix
> @@ -0,0 +1,51 @@
> [...]
> +          assertion = hasAttr cfg.user config.users.users;
> +          message = "Given user does not exist";
> +        }
> +        {
> +          assertion = (cfg.group == defaultGroup) || (hasAttr cfg.group config.users.groups);
> +          message = "Given group does not exist";
> +        }
> +      ];

I directly followed the already-existing Intel TEE counterpart module here https://github.com/NixOS/nixpkgs/blob/1fd628dbf859eda6fd6426ca2f652ecaabb76019/nixos/modules/hardware/cpu/intel-sgx.nix

I agree that it's probably beneficial to use a predefined user/group here, let's see if we can get this set in systemd, same as already exists for SGX https://github.com/systemd/systemd/pull/15593#issuecomment-1209014921
