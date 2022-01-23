From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.manta: add completion
Date: Sun, 23 Jan 2022 15:56:08 +0000
Message-ID: <155921.rc790295697@nixpkgs.nixlore.dev>
In-Reply-To: <155921.rc790179943@nixpkgs.nixlore.dev>
References: <155921@nixpkgs.nixlore.dev> <155921.rc790179943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155921#discussion_r790295697
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -199,6 +199,25 @@ let
> [...]
> +
> +        node ./lib/create_client.js
> +        echo "# node-manta tools v$(cat package.json | json version) completion" >> $completion_file
> +        echo $completion_cmds | xargs -n1 basename | sed -E 's/(.*)/#   \1(1)/' >> $completion_file
> +        echo "" >> $completion_file
> +        for cmd in $completion_cmds; do \
> +          $cmd --completion | grep -v '^#' >> $completion_file; \
> +        done

at the moment, the head of the final completion file looks like this:
```
# node-manta tools v5.2.3 completion
#   mput(1)
#   mln(1)
#   msign(1)
#   mrm(1)
#   muntar(1)
#   mjob(1)
#   mls(1)
#   mrmdir(1)
#   mchmod(1)
#   mget(1)
#   minfo(1)
#   mlogin(1)
#   mmkdir(1)
#   mmpu(1)
#   mchattr(1)
#   mmd5(1)
#   mfind(1)
```
I agree that we don't need the version string, I just adapted everything as it was from upstream.

The other comments are all the commands that the file provides completion for, don't know if that's a nice to have or we just want to leave it out, too?
