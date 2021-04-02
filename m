From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-server: 3.8.0 -> 3.9.0
Date: Fri, 02 Apr 2021 16:32:48 +0000
Message-ID: <118317.rc606314066@nixpkgs.nixlore.dev>
In-Reply-To: <118317.rc606313109@nixpkgs.nixlore.dev>
References: <118317@nixpkgs.nixlore.dev> <118317.rc606313109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118317#discussion_r606314066
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -1,26 +1,26 @@
> [...]
> +  commit = "fc6d123da59a4e5a675ac8e080f66e032ba01a1b";
>  
>    src = fetchFromGitHub {
>      owner = "cdr";
>      repo = "code-server";
> -    rev = "v${version}";
> -    sha256 = "1snc7dbqfz53337h6av2zhkrn54ypanxljs5by4jqczq96c2v6yk";
> +    rev = commit;

For future upgrade of `code-server`, we may try to fetch a later commit that doesn't have functionality changes, only things like dependabot fixes so that the `yarn.lock` things are no longer blockers? So I'd argue that commits make lives easier for future upgraders.
