From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 17 Oct 2023 19:23:18 +0000
Message-ID: <256230.rc1362649371@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362649371
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
> @@ -0,0 +1,121 @@
> [...]
> +        p = p.readlink()
> +        out.append(p)
> +    return out
> +
> +
> +def entrypoint():
> +    if __name__ != "__main__":
> +        return

this pattern is unconventional... why not
```
def entrypoint():
    ...

if __name__ == "__main__":
    entrypoint()
```
