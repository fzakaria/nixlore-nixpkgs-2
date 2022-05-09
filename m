From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 21:32:48 +0000
Message-ID: <172136.rc868487197@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc867822047@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc867822047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868487197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -34,139 +42,101 @@
> [...]
> +        (v: v.lang == lang
> +            && (if version == null then true else isMatching v.version version))
> +        versions);
> +
> +    found-version =
> +      if matching-versions == []
> +      then throw ("No registered Mathematica version found to match"
> +                  + " version=${version} and language=${lang}")

There is no 80 chars line limit in nixpkgs and this makes it easier to grep for the string.
