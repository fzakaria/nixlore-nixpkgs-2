From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: optionally support reloading on config changes
Date: Wed, 03 Nov 2021 19:02:49 +0000
Message-ID: <143147.rc742248218@nixpkgs.nixlore.dev>
In-Reply-To: <143147.patch.f12e976aded8@nixpkgs.nixlore.dev>
References: <143147@nixpkgs.nixlore.dev> <143147.patch.f12e976aded8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143147#discussion_r742248218
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus.nix b/nixos/tests/prometheus.nix
> @@ -245,5 +289,59 @@ in import ./make-test-python.nix {
> [...]
> +            msg = json.loads(log_line)["MESSAGE"]
> +            if "Completed loading of configuration file" in msg:
> +                reloaded_before_switching_finished = True
> +                break
> +            if msg == finished_switching_msg:
> +                break
> +
> +        assert reloaded_before_switching_finished

Just a minor nitpick, but we should probably test if `switch-to-configuration` actually was successful as well. As in if we actually got the "finished switching..." log line.
