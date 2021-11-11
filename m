From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: init at 5.20.4
Date: Thu, 11 Nov 2021 12:12:28 +0000
Message-ID: <145322.rc747448234@nixpkgs.nixlore.dev>
In-Reply-To: <145322.rc746426640@nixpkgs.nixlore.dev>
References: <145322@nixpkgs.nixlore.dev> <145322.rc746426640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145322#discussion_r747448234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roomeqwizard/default.nix b/pkgs/applications/audio/roomeqwizard/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      update-source-version ${pname} "$latestVersion" --version-key=version --print-changes
> +      nixfmt "pkgs/applications/audio/roomeqwizard/default.nix"
> +    else
> +      echo "${pname} is already up-to-date"
> +    fi
> +  '';
> +
> +in runCommand "roomeqwizard-${version}" {

Packages usually use mkDerivation and runCommand is more for simple additions to something. It makes it easier if all packages are similar.
