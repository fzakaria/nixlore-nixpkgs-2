From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 0.17.2 -> 0.17.3
Date: Wed, 07 Jun 2023 10:09:18 +0000
Message-ID: <236266.rc1221317442@nixpkgs.nixlore.dev>
In-Reply-To: <236266.rc1220655645@nixpkgs.nixlore.dev>
References: <236266@nixpkgs.nixlore.dev> <236266.rc1220655645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236266#discussion_r1221317442
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/update.sh b/pkgs/servers/web-apps/lemmy/update.sh
> @@ -14,7 +14,8 @@ const latest_rev = $(curl -q https://api.github.com/repos/${owner}/${server_repo
>    jq -r '.tag_name')
>  const latest_version = $(echo $latest_rev)
>  const current_version = $(jq -r '.version' $directory/pin.json)
> -if (latest_version === $current_version) {
> +echo "latest version: $latest_version, current version: $current_version"
> +if ($latest_version == $current_version) {

```
  if ("$latest_version" === "$current_version") {
                          ^
./pkgs/servers/web-apps/lemmy/update.sh:18: Syntax error in expression (near Id.Arith_Equal)
``` 
I'm not sure why my nixos machine is on oil 0.9 tho, since it's tracking unstable 😕 on nix-darwin I get '0.12.4' for `nix-shell -p oil`

but that version still fails:

```
❯ oil                                                                                                                                                                                      
$ oil
    if ("$latest_version" === "$current_version") {
>                           ^
> ./pkgs/servers/web-apps/lemmy/update.sh:18: Syntax error in expression (near Id.Arith_Equal)
  ./pkgs/servers/web-apps/lemmy/update.sh:18: Syntax error in expression (near Id.Arith_Equal)
                                                                               ^~
[ interactive ]:3: Syntax error in expression (near Id.Expr_Name)
```
