From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 21:43:38 +0000
Message-ID: <229770.c1535450321@nixpkgs.nixlore.dev>
In-Reply-To: <229770@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#issuecomment-1535450321
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay! Pretty cool stuff implemented now.

It's possible to change `dartOutputType` to get any sort of dart output (static bin, aot, jit, kernel, js). Outputs are automatically wrapped depending on the type (`aot-snapshot` uses `dartaotruntime`, `jit-snapshot` and `kernel` uses `dart run`, `js` uses `node`), and this is overridable (setting it to `null` disables wrapping).

It's also now possible to specify custom entry points (that way you won't need to patch the pubspec file or override the phases to e.g. change a bin name).

I plan to document these new features, and split the commits a little.
