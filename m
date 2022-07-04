From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: fix gitlab-registry-cert path condition
Date: Mon, 04 Jul 2022 16:38:55 +0000
Message-ID: <170947.r1027750887@nixpkgs.nixlore.dev>
In-Reply-To: <170947@nixpkgs.nixlore.dev>
References: <170947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170947#pullrequestreview-1027750887
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks :+1:
Came across this recently when I wanted to use existing Let's Encrypt cert+key on the host and found that this service kept overwriting them, consequently breaking the LE files for nginx.

Another issue is that the `registry.issuer` option is only used for generating the key and for the docker-registry service but a hard-coded issuer is used in the gitlab configuration (see https://github.com/NixOS/nixpkgs/blob/d15a095c7ef826d655220c39628d3c6ace5fd569/nixos/modules/services/misc/gitlab.nix#L171). But that's out of scope here, so I'll open a separate PR

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
