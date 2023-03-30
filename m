From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: use dotnet from PATH
Date: Thu, 30 Mar 2023 14:08:47 +0000
Message-ID: <223441.rc1153322851@nixpkgs.nixlore.dev>
In-Reply-To: <223441.patch.6d58c5221aa7@nixpkgs.nixlore.dev>
References: <223441@nixpkgs.nixlore.dev> <223441.patch.6d58c5221aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223441#discussion_r1153322851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -53,50 +49,35 @@ let finalPackage = buildDotnetModule rec {
> [...]
> -      --prefix LD_LIBRARY_PATH : ${sdk_6_0.icu}/lib \
> -      --set-default DOTNET_ROOT ${sdk_6_0}
> -  '';
> +    cat << EOF > "$out/bin/OmniSharp"
> +    #!${stdenv.shell}
> +    export PATH="\''${PATH}:${sdk_6_0}/bin"
> +    dotnet "$out/lib/omnisharp-roslyn/OmniSharp.dll" "\$@"
> +    EOF

Please use makeWrapper which has some safe guards to keep PATH working in case it is not well formatted
