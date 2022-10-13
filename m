From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Thu, 13 Oct 2022 20:33:50 +0000
Message-ID: <189269.rc995097502@nixpkgs.nixlore.dev>
In-Reply-To: <189269.rc994041359@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.rc994041359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r995097502
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ntfy-sh.nix b/nixos/tests/ntfy-sh.nix
> @@ -0,0 +1,20 @@
> [...]
> +  testScript = ''
> +    msg = "Test notification"
> +
> +    machine.wait_for_unit("multi-user.target")
> +
> +    machine.succeed(f"curl -d '{msg}' localhost:80/test")
> +
> +    notif = machine.succeed("curl -s localhost:80/test/json?poll=1 | jq '.message'")

@Tom-Hubrecht @arjan-s Any thoughts on this? Last thing to discuss before it's good to go :)

(To be clear, I'm fine with either really, but would just appreciate feedback. Thanks!)
