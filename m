From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix creates derivations with broken symlinks among their contents
Date: Mon, 15 Aug 2022 17:17:59 +0000
Message-ID: <186812.c1215421958@nixpkgs.nixlore.dev>
In-Reply-To: <186812@nixpkgs.nixlore.dev>
References: <186812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186812#issuecomment-1215421958
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, in one case where this was causing build breakage, I worked around it with:

```nix
{ # added for correct github syntax highlighting context
postConfigure = ''
  find . -xtype l -delete
  if [[ $pname = */* ]]; then
    extraTraverse=../
  fi
  ln -sfT ''${extraTraverse:-}../deps/$pname node_modules/$pname
'';
}
```
