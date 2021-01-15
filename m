From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP_INI_SCAN_DIR env variable ignored by php binary
Date: Fri, 15 Jan 2021 01:26:48 +0000
Message-ID: <109383.c760583569@nixpkgs.nixlore.dev>
In-Reply-To: <109383@nixpkgs.nixlore.dev>
References: <109383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109383#issuecomment-760583569
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was intentional to avoid impure state, IIRC.

The `php` expressions we have now are **very** flexible. You can create a `php` executable to include any configuration desired on the fly like so:
`nix-shell -p 'php.buildEnv { extraConfig =
 "memory_limit = -1"; }'`.

Also keep in mind you can pass configuration via `-d memory_limit=-1` to any `php` instance.
