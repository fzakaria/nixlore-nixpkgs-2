From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: add statements option to replace initialDatabases, ensureDatabases, and ensureUsers options
Date: Sat, 01 Aug 2020 23:15:10 +0000
Message-ID: <94048.c667598715@nixpkgs.nixlore.dev>
In-Reply-To: <94048@nixpkgs.nixlore.dev>
References: <94048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94048#issuecomment-667598715
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin thanks for catching that. It was a mistake that the `plugin-load-add` line was removed. I think most simple way to handle `"auth_socket"` vs `"unix_socket"` is `let unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket"; in ...` :man_shrugging:
