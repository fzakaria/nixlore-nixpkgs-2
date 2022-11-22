From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Tue, 22 Nov 2022 10:36:51 +0000
Message-ID: <193682.rc1029158742@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975864@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1029158742
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/update.sh b/pkgs/development/tools/marksman/update.sh
> @@ -0,0 +1,18 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
> +#shellcheck shell=bash
> +
> +set -eu -o pipefail
> +shopt -s inherit_errexit
> +
> +version=$(curl -s https://api.github.com/repos/artempyanykh/marksman/releases/latest | jq -r .tag_name)

> I just did a double check and it seems to expand correct. I think we are missing an outer quote, so it is resplit.

I don't understand. You still think that `${GITHUB_TOKEN:+"-u \":$GITHUB_TOKEN\""}` is correct? I tested it quite thoroughly before writing here.

Let's try a practical example then. It's very close to the update script:

```bash
#!/usr/bin/env nix-shell
#!nix-shell -I nixpkgs=./. -i bash -p curl

set -eu -o pipefail
set -x

api_url=https://api.github.com/user

curl -v ${GITHUB_TOKEN:+"-u \":$GITHUB_TOKEN\""} "$api_url"
curl -v ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$api_url
```

When I export a valid token to GITHUB_TOKEN variable, then first request returns:
```json
{
  "message": "Requires authentication",
  "documentation_url": "https://docs.github.com/rest/reference/users#get-the-authenticated-user"
}
```
You can also notice a message from curl: `* Server auth using Basic with user ' "'`. Password have extra `"` at the end. You can base64 decode `authorization` header to verify it.
