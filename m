From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 0.17.2 -> 0.17.3
Date: Wed, 07 Jun 2023 09:14:19 +0000
Message-ID: <236266.rc1221229423@nixpkgs.nixlore.dev>
In-Reply-To: <236266.rc1220655645@nixpkgs.nixlore.dev>
References: <236266@nixpkgs.nixlore.dev> <236266.rc1220655645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236266#discussion_r1221229423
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

I've made a couple of tests, it looks like a difference introduced in one of the latest versions of oil.
You guys might be on two different versions of oil.
I realise now that making a script with a non standard shell can be confusing.
What Bill is suggesting is the recommended way with oil 0.15.0 it seems.
you can both try `nix-shell  -p oil` and `oil --version` to check the versions.
if you just run `oil`, you'll get an interactive shell.
you can both verify that
```
const latest_version = "0.17.3"
const current_version = "0.17.2"
if ("$latest_version" === "$current_version") { echo "true" } else { echo "false" }
```
I'm guessing it's a more future proof way of writing this
let me know if this fails.
