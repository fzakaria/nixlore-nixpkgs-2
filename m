From: "alaviss" <alaviss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: systemd-homed support
Date: Mon, 12 Dec 2022 02:09:27 +0000
Message-ID: <205121.rc1045351126@nixpkgs.nixlore.dev>
In-Reply-To: <205121.rc1045285554@nixpkgs.nixlore.dev>
References: <205121@nixpkgs.nixlore.dev> <205121.rc1045285554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205121#discussion_r1045351126
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-userdbd.nix b/nixos/tests/systemd-userdbd.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    def getUserRecord(name):
> +      Interface = "unix:/run/systemd/userdb/io.systemd.Multiplexer/io.systemd.UserDatabase"
> +      payload = json.dumps({
> +        "service": "io.systemd.Multiplexer",
> +        "userName": name
> +      })
> +      return json.loads(machine.succeed(f"varlink call {Interface}.GetUserRecord {quote(payload)}"))

I can add a `getent` test but I'm not sure if it will do a lot.

`nss-systemd` have a fallback system so if it can't query the varlink interface it will just use the internal implementation instead.
