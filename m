From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Wed, 07 Oct 2026 21:06:42 +0000
Message-ID: <93784.c6046859581@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-6046859581
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still an issue 🙃 

I ran into it trying to merge my Darwin and NixOS configs into a unified flake.nix with different named machines

---

For example, I'm trying to be able to have one git config apply to both Darwin and NixOS. I have to include this workaround in order to make it work.

```nix
      # Nixpkgs builds git on Darwin with its own store path as sysconfdir, so
      # it never reads /etc/gitconfig: https://github.com/NixOS/nixpkgs/issues/93784
      environment.variables.GIT_CONFIG_SYSTEM = "/etc/gitconfig";
```
