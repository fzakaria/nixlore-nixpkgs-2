From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convenient-test-manager: init at 1.2.1
Date: Thu, 19 Jan 2023 16:35:29 +0000
Message-ID: <208778.rc1081531745@nixpkgs.nixlore.dev>
In-Reply-To: <208778.rc1081410758@nixpkgs.nixlore.dev>
References: <208778@nixpkgs.nixlore.dev> <208778.rc1081410758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208778#discussion_r1081531745
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convenient_test_manager/default.nix b/pkgs/development/tools/convenient_test_manager/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    exec = "${placeholder "out"}/bin/convenient_test_manager";
> +    icon = "convenient_test_manager";
> +    desktopName = "Convenient Test Manager";
> +    genericName = "Flutter test runner";
> +    categories = [ "Development" ];
> +  };
> +
> +  vendorHash = "sha256-iR/U2vQQqj95j1XkgW3/u7DQzwQrNmho9M4yLvefb4A=";

ahhh damn. I see it now. Flutter packaging is a hellscape rn, because there is **something** indeterministic in the way deps are fetched that

- a) we need to nuke
- b) we haven't figured out yet.

for more details, see https://github.com/NixOS/nixpkgs/pull/210287. This issue is pretty new to me, too, so I guess we should wait until that gets fixed :(
