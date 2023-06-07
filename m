From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 0.17.2 -> 0.17.3
Date: Wed, 07 Jun 2023 15:32:45 +0000
Message-ID: <236266.rc1221804321@nixpkgs.nixlore.dev>
In-Reply-To: <236266.rc1220655645@nixpkgs.nixlore.dev>
References: <236266@nixpkgs.nixlore.dev> <236266.rc1220655645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236266#discussion_r1221804321
X-GitHub-Login: happysalada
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

Oil on unstable is at version 0.15.0 lol
Lets change it to this then
if ("$latest_version" === "$current_version") 

If by the next version update this still fails for you @marcusramberg lets brainstorm again what we can do about it.
