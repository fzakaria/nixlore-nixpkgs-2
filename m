From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: optionally support reloading on config changes
Date: Thu, 04 Nov 2021 11:17:13 +0000
Message-ID: <143147.rc742742200@nixpkgs.nixlore.dev>
In-Reply-To: <143147.rc742248218@nixpkgs.nixlore.dev>
References: <143147@nixpkgs.nixlore.dev> <143147.rc742248218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143147#discussion_r742742200
X-GitHub-Login: basvandijk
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

Good point. It is implicitly tested by the next check which tests if the new `s3-node_exporter` is present in the config but it's good and simple to test for it anyway. Done.
