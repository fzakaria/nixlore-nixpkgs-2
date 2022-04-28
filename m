From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 09:21:03 +0000
Message-ID: <170346.rc860672721@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc858115889@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc858115889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r860672721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
> @@ -49,21 +49,21 @@ buildPythonApplication rec {
> [...]
> +    "python_dotenv"
> +    "python_frontmatter"
> +    "requests"
> +    "validators"
> +    "tinydb"
> +    "flask-login"
> +    "Flask_WTF"
> +    "Flask"

> I am thinking a completely different approach too. Maybe we want to always relax version restrictions, so we could instead just have the hook strip all version restrictions and keep the `removePythonDeps` for the cases where we want to remove a dependency for some reason (removing linters for example).

That sounds interesting but definitely needs documentation.



> Another option: `relaxPythonDeps = true;` So if it is a boolean, we relax/remove all dependencies, otherwise we follow the list.

Even better.
