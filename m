From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 15:43:45 +0000
Message-ID: <125350.rc644908412@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644908412
X-GitHub-Login: roberth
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

While it's already much better, this is still a bit awkward. Ideally changes in configuration would not require a rebuild.
If we're lucky, we might still be able to use an environment variable instead of hardcoding it into the store path, although that's not the default property file behavior.

Somewhat relevant discussion https://stackoverflow.com/questions/2263929/regarding-application-properties-file-and-environment-variable. If it's built on apache commons, we're lucky.
