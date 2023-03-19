From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_7: 7.0.201 -> 7.0.202
Date: Sun, 19 Mar 2023 18:57:19 +0000
Message-ID: <221518.rc1141449546@nixpkgs.nixlore.dev>
In-Reply-To: <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
References: <221518@nixpkgs.nixlore.dev> <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221518#discussion_r1141449546
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -37,7 +39,7 @@ for package in *; do
>    for version in *; do
>      id=$(xq -r .package.metadata.id "$version/$package".nuspec)
>  
> -    if [[ -e "$excluded_source/$id.$version".nupkg ]]; then
> +    if grep -q "$id.$version.nupkg" "$excluded_list"; then

```suggestion
    if grep -qxF "$id.$version.nupkg" "$excluded_list"; then
```
* -x: Matches whole line (without this the pattern `x.1.0.0.nupkg` matches the file `fox.1.0.0.nupkg`
* -F: Interprets the pattern as a fixed string instead of a regular expression. Otherwise the `.` in the pattern will match any character.
