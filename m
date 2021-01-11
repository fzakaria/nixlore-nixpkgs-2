From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 00:53:46 +0000
Message-ID: <108947.c757576370@nixpkgs.nixlore.dev>
In-Reply-To: <108947@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#issuecomment-757576370
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn I actually started with that approach [here](https://github.com/kevingriffin/plugin-foreign-env/commit/9e92894586ef3e49d03fbcedfcae311e0e75fada), but decided against it because interpolation was a problem: it's done eagerly, so if your config has `environment.variables.FOO = (tty)`, you'll get something like `(no tty)`as the value, because the subshell was evaluated at precompute time, not runtime as was intended.
