From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sat, 23 Jul 2022 19:55:19 +0000
Message-ID: <181963.rc928159331@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc927588228@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc927588228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928159331
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    	      leaveDotGit = true;
> +    	    };
> +    	    doCheck = false;
> +    	  });
> +    	EOS
> +      return 1
> +    }
> +    SCRIPT

> When this description is shown, the current version of ble.sh is different from master branch,

This message would be shown any time the user calls `ble-update` regardless of whether the current version matches with the master or not.

In addition, `ble-update` is not the command to update ble.sh to the master version, but the command to update it to the latest version of the current installation source. For example, if you are using v0.3, ble-update will update ble.sh to the latest version of `v0.3-master`. If you are using the nightly version, it will update ble.sh to the latest version of `ble-nightly.tar.xz` distributed on the release page. If you are using `blesh` in AUR, it will update ble.sh to the latest version of ble-0.3 in AUR. `blesh-git` in AUR is exceptional but intensionally designed to use the latest `master`.

Oh, in this sense, maybe we can make `ble-update` update ble.sh to the latest version in `nixpkgs` when the local version is behind the version in nixpkgs? Actually, this is the expected behavior of `ble-update`.
