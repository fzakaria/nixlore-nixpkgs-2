From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Tue, 20 Jun 2023 10:38:03 +0000
Message-ID: <207187.c1598529799@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1598529799
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this again today, this time we wanted to `mkChangedOptionModule` `settings.foo` to `settings.bar`, where `settings` is an RFC 42-style submodule. This makes me think that this PR is not ideal, because it would pollute `settings` with `warnings` and `assertions` attributes that would have to be removed. I think those belong under `_module` as well.

Context: https://github.com/nix-community/home-manager/pull/4086/files#r1235087054
