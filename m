From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 27 Oct 2023 21:54:44 +0000
Message-ID: <158513.r1702556000@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#pullrequestreview-1702556000
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PAM bits look okay to me. Some things I'd suggest you try out:

1. It looks like pwquality can be configured either with PAM module arguments or with `pwquality.conf`. The advantage of using module arguments is that in principle, these can be configured differently per-service. Also, it keeps the config isolated so that it won't conflict with any other libpwquality users. You can keep the same `settings` definition and apply it to the `settings` attribute of the rule. (Bonus: This lets you drop the custom conf file code.) 

2. You can move the config to `pamOpts` if you would like. This would allow configuring the module differently for different services. This part of `pam.nix` is overdue for refactoring, but there are enough modules using it that it won't hurt to add one more. If you do make this switch, be sure to leave a `security.pam.pwquality.enable` option that enables the module for all services.
