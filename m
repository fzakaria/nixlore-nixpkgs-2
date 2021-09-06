From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Mon, 06 Sep 2021 19:29:46 +0000
Message-ID: <126713.rc703050403@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc693010232@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc693010232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r703050403
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -908,47 +1011,223 @@ def unblock(self) -> None:
> [...]
> +        self.pid = self.process.pid
> +        self.fd = os.fdopen(pty_master, "w")
> +        self.fd.write("version\n")
> +
> +        # TODO: perl version checks if this can be read from
> +        # an if not, dies. we could hang here forever. Fix it.
> +        assert self.process.stdout is not None
> +        self.process.stdout.readline()

Because the current PR already improves the current implementation, i would suggest to postpone this ;)
