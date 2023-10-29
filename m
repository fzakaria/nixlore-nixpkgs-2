From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Sun, 29 Oct 2023 14:29:38 +0000
Message-ID: <260518.c1784129737@nixpkgs.nixlore.dev>
In-Reply-To: <260518@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1784129737
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sinavir, thank you very much for pointing out mistakes!
> 
> NixOS castopod package&service is a joint effort of several people.
> 
> As for the nginx options, I find some examples of NixOS services with such pattern:
> 
> ```nix
>     nginx = mkOption {
>       type = types.submodule (
>         recursiveUpdate
>           (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {}
>       );
> ```
> 
> But I'm not sure it's the right way, because it bloats the package and manual with lots of nginx options (inherited from nginx). Example in `castopod.md` assumed exactly this implementation (but it's not implemented in code). What do you think?

I do not know the nixpkgs standard on this subject. I was just pointing that the doc wasn't sticking to the implementation but I see that it is not the case anymore.
