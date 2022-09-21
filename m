From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 06:32:36 +0000
Message-ID: <192041.rc976084997@nixpkgs.nixlore.dev>
In-Reply-To: <192041.rc975800652@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.rc975800652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r976084997
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/update.py b/pkgs/tools/games/minecraft/optifine/update.py
> @@ -0,0 +1,63 @@
> [...]
> +# read previous versions
> +d = os.path.dirname(os.path.abspath(__file__))
> +with open(os.path.join(d, 'versions.json'), 'r') as f:
> +    prev = json.load(f)
> +
> +# write a change summary
> +print('Writing summary to versions.log... ', end='')
> +with open(os.path.join(d, 'versions.log'), 'w') as f:

Yes. I did this unfortunately since the maintainer script actually redirects stdout, so the output is "muted" and not readable. But I have found a different solution now.
