From: "alaviss" <alaviss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: systemd-homed support
Date: Wed, 21 Dec 2022 07:38:20 +0000
Message-ID: <205121.rc1054065072@nixpkgs.nixlore.dev>
In-Reply-To: <205121.rc1045285554@nixpkgs.nixlore.dev>
References: <205121@nixpkgs.nixlore.dev> <205121.rc1045285554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205121#discussion_r1054065072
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

> Hmmh, we could hide `/etc/userdb/test-user-dropin.user` for the getent process with libredirect, like we hide `/etc/hosts` (so these lookups can only succeed if they go via ns(n)cd).

Yea but all lookup using `nss-systemd` has to go through `nscd` which can see all files anyway :p

I think for userdbd this simple check is enough.
