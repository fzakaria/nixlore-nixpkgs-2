From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Sun, 26 Jun 2022 20:12:47 +0000
Message-ID: <179155.r1019473647@nixpkgs.nixlore.dev>
In-Reply-To: <179155@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#pullrequestreview-1019473647
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for submitting this! The intention of this PR is clear + important, however the implementation needs to be more careful to not entirely break existing systems. My two suggestions are:

- Set the default group value (`lib.mkDefault`) to `caddy` for each required certificate as we do for [other web servers](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix#L689)
- Add a note to the changelog
