From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 04 May 2021 21:25:25 +0000
Message-ID: <121728.c832259038@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832259038
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjlbach The only thing I'm not sure about is whether `Umask` also applies to `ExecStartPre`. Can you paste the file permissions before and after this change?
The use of `chmod` is fine since it only write-protects the configuration. `Umask` is responsible for preventing other users from reading the configuration.

There is one more problem I have: This change doesn't actually help because the `environmentFile` has to be world-readable due to the use of `DynamicUser`. Any idea how to fix that?

Also, would it make sense to use envsubst's `-no-unset` and `-no-empty`?
