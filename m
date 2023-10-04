From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 19:30:43 +0000
Message-ID: <259039.c1747511222@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747511222
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment is not quite accurate. The setuid wrappers are not affected because the wrapped program still gets `AT_SECURE=1`. But the capability wrappers don't (due to the very hacky way they work), and there are things in nixpkgs which have pretty dangerous capabilities (right now, one with `CAP_FOWNER`, and the other with `CAP_SYS_ADMIN`).
