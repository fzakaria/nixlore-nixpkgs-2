From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 10 Jun 2021 12:42:01 +0000
Message-ID: <125350.rc649144462@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc644908412@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc644908412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r649144462
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    22c22
> +    < server.logs=server/logs/
> +    ---
> +    > server.logs=${server-logs}
> +    24c24
> +    < server.port=1729
> +    ---
> +    > server.port=${server-port}

according to the typedb team not;
only at startup as a cli option or in the config file;

I decided to add a wrapper script again that makes it possible to change the three configuration options via environment variables.
at least until I am able to change the implementation of the property file reader in the typedb.

I am still debugging it, but at least it builds and the tests run fine now;
there are still some issues though...
