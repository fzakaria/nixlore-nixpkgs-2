From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Tue, 20 Sep 2022 20:48:00 +0000
Message-ID: <192041.rc975800652@nixpkgs.nixlore.dev>
In-Reply-To: <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r975800652
X-GitHub-Login: IvarWithoutBones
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

Would be better to just print to standard output IMO, just so you dont have to remember to delete this temporary file. You will pretty much always want to commit right after running this anyway.
