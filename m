From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Sat, 17 Apr 2021 09:44:31 +0000
Message-ID: <119454.rc615234229@nixpkgs.nixlore.dev>
In-Reply-To: <119454.rc615006993@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.rc615006993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r615234229
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/update.sh b/pkgs/applications/networking/instant-messengers/mikutter/update.sh
> @@ -0,0 +1,51 @@
> [...]
> +        echo "[ERROR] Please run the following instead:" >&2
> +        echo >&2
> +        echo "    % nix-shell maintainers/scripts/update.nix --argstr path mikutter" >&2
> +        exit 1
> +    fi
> +
> +    latestVer="$(queryLatestVersion)"
> +    if [[ "$currentVer" == "$latestVer" ]]; then

Dropping quotes would result in incorrect behavior in some cases because expanded variables on the right hand side of the comparison would be interpreted as a glob pattern when using the `[[` builtin. For example:

```bash
currentVer='1.0.0'
latestVer='1*'
if [[ $currentVer == $latestVer ]]; then
  echo 'up to date'
fi
```

The above script would output "up to date" because the `*` in latestVer is interpreted as a wildcard character.

Though quotes should be unnecessary for the left hand side, I still think it's a good idea to just quote it anyways because missing quotes do more harm than redundant ones when dealing with shell scripts.
