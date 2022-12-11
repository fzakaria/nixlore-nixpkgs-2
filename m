From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: systemd-homed support
Date: Sun, 11 Dec 2022 19:32:36 +0000
Message-ID: <205121.rc1045285554@nixpkgs.nixlore.dev>
In-Reply-To: <205121.patch.0cc87ab90190@nixpkgs.nixlore.dev>
References: <205121@nixpkgs.nixlore.dev> <205121.patch.0cc87ab90190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205121#discussion_r1045285554
X-GitHub-Login: flokli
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

Can you add some tests using`getent` here, to make sure the NSS side of things also works?

Or could this potentially be folded into `nixos/tests/nscd.nix`, having one machine config with and one without userdbd enabled?
