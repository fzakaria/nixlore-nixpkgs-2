From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Make challenges world readable
Date: Mon, 26 Oct 2020 02:59:35 +0000
Message-ID: <101726.c716275249@nixpkgs.nixlore.dev>
In-Reply-To: <101726@nixpkgs.nixlore.dev>
References: <101726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101726#issuecomment-716275249
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this was added in https://github.com/NixOS/nixpkgs/pull/91121 but I didn't see any discussion/specific rationale for it, lmk if I missed something. (Learned a neat trick with PrivateTmp and BindPath from that PR!)
I think this PR may supersede https://github.com/NixOS/nixpkgs/pull/100356 but I'm not sure.

Note that I also ran into https://github.com/NixOS/nixpkgs/issues/101389#issuecomment-716250222 some additional setup to be able to get a cert for PostgreSQL, but this was the first hurdle I ran into and think it will be useful for other non-PostgreSQL services.

Code where lego writes out files:
- [accounts](https://github.com/go-acme/lego/blob/918037b8aff5f0fd6db9d5c96ef49608dfe403b7/cmd/accounts_storage.go#L125) and [certs](https://github.com/go-acme/lego/blob/918037b8aff5f0fd6db9d5c96ef49608dfe403b7/cmd/certs_storage.go#L175) use [0600](https://github.com/go-acme/lego/blob/918037b8aff5f0fd6db9d5c96ef49608dfe403b7/cmd/setup.go#L19)
- [challenge files in the webroot](https://github.com/go-acme/lego/blob/918037b8aff5f0fd6db9d5c96ef49608dfe403b7/providers/http/webroot/webroot.go#L28-L44)

cc @m1cr0man @NixOS/acme
