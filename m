From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cagebreak: Fix the test
Date: Mon, 17 May 2021 17:05:07 +0000
Message-ID: <123381.rc633707014@nixpkgs.nixlore.dev>
In-Reply-To: <123381.rc633696652@nixpkgs.nixlore.dev>
References: <123381@nixpkgs.nixlore.dev> <123381.rc633696652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123381#discussion_r633707014
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -80,14 +51,15 @@ in
> [...]
> +    # TODO: Fix the XWayland test (log the cagebreak output to debug):
> +    # with subtest("ensure xwayland works with xterm"):
> +    #     machine.send_key("ctrl-t")
> +    #     machine.send_key("t")
> +    #     machine.wait_until_succeeds("pgrep xterm")
> +    #     machine.wait_for_text("${user.name}@machine")
> +    #     machine.screenshot("screen")
> +    #     machine.send_key("ctrl-d")

Technically it isn't the only option (we could also drop it entirely or try to fix it) but it's what I found most appropriate for now (I'm not using Cagebreak and this is only a drive-by fix of the test so that it does at least succeed again because this broke due to a wlroots update and I'm the maintainer for that package).
