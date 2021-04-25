From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Sun, 25 Apr 2021 19:00:20 +0000
Message-ID: <99968.rc619860573@nixpkgs.nixlore.dev>
In-Reply-To: <99968.rc619840419@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.rc619840419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r619860573
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -97,4 +99,64 @@ in
> [...]
> +
> +    passthru = {
> +      inherit executableName;
> +      inherit (unwrapped) pname version; # for home-manager module
> +    };
> +
> +    meta = meta // {
> +      description = ''

> I think it would be better if this description didn't replace the original, but extended it by this paragraph.

> the descriptions of the unwrapped packages should mention that this FHS wrapped package exist

I think this would be awkward in practice, If I extended the unwrapped version which contains a reference to the fhs version, then the fhs version would mention itself from the unwrapped POV and then detail how it's different.

I think this is mostly subjective. If someone was searching using https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=vscode , then they would find both results. And I think the current description would make the distinction clearer.
