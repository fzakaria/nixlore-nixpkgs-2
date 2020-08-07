From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 07 Aug 2020 06:42:28 +0000
Message-ID: <93659.rc466851402@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc465909525@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc465909525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r466851402
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,271 @@
> [...]
> +        description = "Install secret ${secret.path}";
> +        after = ["gpg-agent.service"];
> +        wants = ["gpg-agent.service"];
> +        script = ''
> +          set -o pipefail
> +          set -eux
> +          decrypt() {
> +            ${pkgs.gnupg}/bin/gpg --homedir '${gnupgHome}' --no-autostart --batch --decrypt '${secret.gpg}' |

If you mean to continue the command across the line-break, the pipe makes it unnecessary:

```
$ echo foo |
> cat
foo
```

(This works at least in Bash, dash, and Zsh.)
