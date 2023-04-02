From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Sun, 02 Apr 2023 13:30:49 +0000
Message-ID: <216737.rc1155312754@nixpkgs.nixlore.dev>
In-Reply-To: <216737.patch.ce6f0af95432@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.patch.ce6f0af95432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1155312754
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
> @@ -0,0 +1,51 @@
> [...]
> +          machine.succeed("xauth merge ${user.home}/.Xauthority")
> +
> +      with subtest("Check that logging in has given the user ownership of devices"):
> +          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
> +
> +      with subtest("Check if Budgie session components actually start"):
> +          machine.wait_until_succeeds("pgrep budgie-wm")
> +          machine.wait_for_window("budgie-wm")

Hmmm, this step (actually grepping for `budgie-wm` in `xwininfo -root -tree`) fails when rebased to the GNOME 44 branch but the VM starts and seems to work. By using mutter 43 the test runs fine.

Is this expected? 

![](https://user-images.githubusercontent.com/20080233/229355645-57f5f710-a6b0-4f79-838a-35a66ddd3f55.png)
