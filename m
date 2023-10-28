From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Sat, 28 Oct 2023 15:21:21 +0000
Message-ID: <260518.c1783846290@nixpkgs.nixlore.dev>
In-Reply-To: <260518@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1783846290
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sinavir, thank you very much for pointing out mistakes!

NixOS castopod package&service is a joint effort of several people.

---

As for the nginx options, I find some examples of NixOS services with such pattern:
```nix
    nginx = mkOption {
      type = types.submodule (
        recursiveUpdate
          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {}
      );
```
But I'm not sure it's the right way, because it bloats the package and manual with lots of nginx options (inherited from nginx). Example in `castopod.md` assumed exactly this implementation (but it's not implemented in code). What do you think?
