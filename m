From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang_odbc not building correctly on OSX/darwin
Date: Sat, 28 Nov 2020 08:42:41 +0000
Message-ID: <94644.c735126643@nixpkgs.nixlore.dev>
In-Reply-To: <94644@nixpkgs.nixlore.dev>
References: <94644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94644#issuecomment-735126643
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I change `unixODBC` with `libiodbc` in `erlang/generic-builder.nix` the linker check does not fail anymore. Although, the build fails this seems like progress.

Can anyone comment on how / where one can change the flags from `-liodbc` to `-lodbc`? I think this should happen in the prepatch phase, but I don't know how to inspect the configure scripts...

---

Further digging shows that this was already an issue with homebrew some time ago https://github.com/Homebrew/legacy-homebrew/issues/38845#issuecomment-96484544

I think the culprit could be this line: https://github.com/erlang/otp/blob/OTP-23.1.2/lib/odbc/configure.in#L159 

Although I'm not sure what would need fixing there 😕
