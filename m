From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent does not include integration/plugins
Date: Sun, 21 May 2023 02:22:10 +0000
Message-ID: <222932.c1556065887@nixpkgs.nixlore.dev>
In-Reply-To: <222932@nixpkgs.nixlore.dev>
References: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932#issuecomment-1556065887
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dd-jmxfetch` is a vestige of the old agent. It was a python wrapper that launched that jmx java thing. https://github.com/nixos/nixpkgs/blob/f6daa33900a71529aa7835cb5dbed5ddf854ec32/pkgs/tools/networking/dd-agent/default.nix#L39

1. `pkgs.python` can most definitely be removed
2. The `jmx` check is broken. I imagine we'd need to package https://github.com/DataDog/jmxfetch?
