From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: 2021-05-20 -> 2021-09-08, use buildDotnetModule
Date: Sat, 20 Nov 2021 20:00:07 +0000
Message-ID: <144165.rc753708898@nixpkgs.nixlore.dev>
In-Reply-To: <144165.patch.d820154199fc@nixpkgs.nixlore.dev>
References: <144165@nixpkgs.nixlore.dev> <144165.patch.d820154199fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144165#discussion_r753708898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/updater.sh b/pkgs/development/dotnet-modules/python-language-server/updater.sh
> @@ -0,0 +1,41 @@
> [...]
> +new_version="$(jq -r ".date" < repo_info | cut -d"T" -f1)"
> +new_hash="$(jq -r ".sha256" < repo_info)"
> +new_rev="$(jq -r ".rev" < repo_info)"
> +rm repo_info
> +
> +old_rev="$(sed -nE 's/\s*rev = "(.*)".*/\1/p' ./default.nix)"
> +
> +if [[ "$new_rev" == "$old_rev" ]]; then

```suggestion
if [[ $new_rev == $old_rev ]]; then
```
shellcheck would have a problem with this: quoting both sides has strange side effects.
