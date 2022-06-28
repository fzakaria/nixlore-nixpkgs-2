From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add changelogger package
Date: Tue, 28 Jun 2022 18:47:39 +0000
Message-ID: <179450.rc908828004@nixpkgs.nixlore.dev>
In-Reply-To: <179450.patch.b607d51a88ef@nixpkgs.nixlore.dev>
References: <179450@nixpkgs.nixlore.dev> <179450.patch.b607d51a88ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179450#discussion_r908828004
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/changelogger/default.nix b/pkgs/tools/misc/changelogger/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to manage your changelog file in Markdown";
> +    homepage    = "https://github.com/MarkusFreitag/changelogger";
> +    changelog   = "https://github.com/MarkusFreitag/changelogger/blob/v${version}/CHANGELOG.md";
> +    license     = licenses.mit;
> +    platforms   = platforms.all;

I doubt that Go can be built for all platforms. It would be safer to remove this line so it would default to Linux + Darwin.
