From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Sat, 26 Mar 2022 11:17:02 +0000
Message-ID: <164372.rc835753090@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc832896086@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc832896086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r835753090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorSha256 = "sha256-xJMWPDuqoNtCCUnKuUvwlYztyrej1uZttC0NsDvYnXI=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    go run main.go --generate-man-page > $out/${pname}.1
> +    installManPage $out/${pname}.1

🤔 Then it might not work with installManPage. I am not sure actually. Anyway we don't want to pipe it to $out/*.1.

```suggestion
    go run main.go --generate-man-page > ${pname}.1
    installManPage ${pname}.1
```
