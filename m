From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 07 Nov 2023 02:13:23 +0000
Message-ID: <252057.rc1384265725@nixpkgs.nixlore.dev>
In-Reply-To: <252057.patch.a737426033d5@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev> <252057.patch.a737426033d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#discussion_r1384265725
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/channel-pin.yml b/.github/workflows/channel-pin.yml
> @@ -0,0 +1,118 @@
> [...]
> +            # Only don't make a PR if only the pin file changed, not if it was added/removed
> +            if [[ -f "$oldPath"/"$pinFile" ]] \
> +              && [[ -f "$newPath"/"$pinFile" ]] \
> +              && diff --recursive --exclude "$pinFile" "$oldPath" "$newPath"; then
> +              echo "Nothing changed, no PR to update the pin necessary"
> +              create_pr=
> +            else
> +              echo "The channel changed, PR to update the pin is necessary"

```suggestion
              echo "The channel changed, and there have been non-channel-pin changes, so a PR to update the pin is necessary"
```
