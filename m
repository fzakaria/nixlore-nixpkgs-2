From: "guillemcanal" <guillemcanal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP environments try to load extensions more than once
Date: Sat, 29 Jan 2022 13:56:07 +0000
Message-ID: <127820.c1024916497@nixpkgs.nixlore.dev>
In-Reply-To: <127820@nixpkgs.nixlore.dev>
References: <127820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127820#issuecomment-1024916497
X-GitHub-Login: guillemcanal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really the same issue but PHP scripts using the Composer `XdebugHandler` component to disable the xdebug extension at runtime (like PHPStan or Infection PHP) will load PHP extensions twice.

As demonstrated here : https://gist.github.com/guillemcanal/92f4a97bb31d25522a9a7658a5ff5019

This is caused by the Bash wrapper script created by Nix which export `PHP_INI_SCAN_DIR` with a fixed value.
