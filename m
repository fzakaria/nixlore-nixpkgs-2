From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 0.17.2 -> 0.17.3
Date: Wed, 07 Jun 2023 13:29:28 +0000
Message-ID: <236266.rc1221607452@nixpkgs.nixlore.dev>
In-Reply-To: <236266.rc1220655645@nixpkgs.nixlore.dev>
References: <236266@nixpkgs.nixlore.dev> <236266.rc1220655645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236266#discussion_r1221607452
X-GitHub-Login: billewanick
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

I have version `Oil version 0.12.9`, the code above works for me.
I'd be fine changing it to this:

```
❯ nix-shell -p oil --run oil
oil$ const latest_version = "0.17.3"
oil$ const current_version = "0.17.2"
oil$ if ("$latest_version" === "$current_version") { echo "true" } else { echo "false" }
false
oil$ 
```


>  I realise now that making a script with a non standard shell can be confusing.

Ah but that's also where all the fun is. We knew we'd run into something like this eventually.
