From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nano: replace with script using GNU expect
Date: Thu, 24 Feb 2022 19:57:24 +0000
Message-ID: <161707.rc814220982@nixpkgs.nixlore.dev>
In-Reply-To: <161707.rc814218060@nixpkgs.nixlore.dev>
References: <161707@nixpkgs.nixlore.dev> <161707.rc814218060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161707#discussion_r814220982
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/nano/test-with-expect.nix b/pkgs/applications/editors/nano/test-with-expect.nix
> @@ -0,0 +1,34 @@
> +{ nano, expect, runCommand, writeScriptBin }:
> +
> +let expectScript = writeScriptBin "expect-script" ''
> +  #!${expect}/bin/expect -f
> +
> +  # Load nano
> +  spawn nano /tmp/file.txt

eh I guess I'll just use cwd, thanks for pointing it out.
