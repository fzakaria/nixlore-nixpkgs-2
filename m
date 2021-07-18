From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache: php segfault on 20.09
Date: Sun, 18 Jul 2021 12:16:41 +0000
Message-ID: <130394.c882047785@nixpkgs.nixlore.dev>
In-Reply-To: <130394@nixpkgs.nixlore.dev>
References: <130394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130394#issuecomment-882047785
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't use the `event` `mpm` with `enablePHP`. Use `phpfpm` instead of `enablePHP`, or if that isn't an option set `services.httpd.mpm = "prefork";`.

See [this](https://httpd.apache.org/docs/2.4/howto/http2.html#mpm-config) for a reference to `apache` crashing with `prefork` as you are experiencing.
