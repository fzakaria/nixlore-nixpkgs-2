From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:35:02 +0000
Message-ID: <148006.rc759191083@nixpkgs.nixlore.dev>
In-Reply-To: <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r759191083
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -15,80 +34,123 @@ rec {
> [...]
> +              </target>
> +            </project>' > /build/build.xml
> +          ${eclipse}/bin/eclipse \
> +            -noSplash \
> +            -configuration /build/configuration \
> +            -application org.eclipse.ant.core.antRunner \
> +            -buildfile /build/build.xml
> +        '' + (sanitizeUpdateSite "$out");

There is a simpler way to mirror repositories than using an ant task... but unfortunately it mirrors the entire repository which means we can't have a reliable output hash. The ant task allows us to "slice" the repository, i.e. include only the specified installable units (features/plugins).
