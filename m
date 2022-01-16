From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: Add unlock FIDO2 authenticator
Date: Sun, 16 Jan 2022 12:30:10 +0000
Message-ID: <153885.c1013867266@nixpkgs.nixlore.dev>
In-Reply-To: <153885@nixpkgs.nixlore.dev>
References: <153885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153885#issuecomment-1013867266
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After `fido2luks` is executed, every key press is echoed to the terminal. Calling `stty -echo` do not solve the issue. I think is is better to use bash builtin `read` to get the password and pass it via `--pin-source` to `fido2luks`.
