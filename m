From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: Delegate permissions to parent dataset if target is missing
Date: Mon, 27 Sep 2021 17:00:18 +0000
Message-ID: <138742.c928072755@nixpkgs.nixlore.dev>
In-Reply-To: <138742@nixpkgs.nixlore.dev>
References: <138742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138742#issuecomment-928072755
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ju1m Thanks for testing, I'll address your feedback this afternoon (about 8-9 hours from now, I hope), but in the meanwhile I'd want to ask a question for the unallow command, would it in your opinion be worth to run a `zfs allow` to look for permissions on the parent/child datasets to check if permissions exists before dropping them? Maybe look for the exact one we set to not run an unallow to permissions a user might have set?

@etu, I would not bother with that because those permissions only concern `cfg.user`, which should be a dedicated user for `syncoid`, hence it's ok for me to assume that solely the `syncoid` module has to be in control of allowing/unallowing the permissions ([which can now even be customized](https://github.com/NixOS/nixpkgs/pull/133716)).

On that topic, I'm considering changing the `syncoid` module so that it [uses `DynamicUser=` and enables to send the same dataset to multiple targets ](https://github.com/NixOS/nixpkgs/pull/133716#discussion_r688808405).
