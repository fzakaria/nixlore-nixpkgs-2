From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: Options for client certificates
Date: Mon, 21 Sep 2020 20:36:24 +0000
Message-ID: <96401.c696360256@nixpkgs.nixlore.dev>
In-Reply-To: <96401@nixpkgs.nixlore.dev>
References: <96401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96401#issuecomment-696360256
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this put the client's private key into the nix store?

Good point.

It does if you use a path: `key = ./foo-client-key.pem`
It does *not* if you use a string: `key = "/var/lib/foo/client-key.pem"`

Experienced Nix users will know to use a path-in-a-string to avoid this problem, but you're right: There's no reason to leave this sharp edge here.  I changed `types.path` to `types.strMatching "/.*"`.

Thanks.
