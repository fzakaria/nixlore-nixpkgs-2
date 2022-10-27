From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jnoortheen.nix-ide: 0.1.23 -> 0.2.1
Date: Thu, 27 Oct 2022 20:23:05 +0000
Message-ID: <198007.c1294023503@nixpkgs.nixlore.dev>
In-Reply-To: <198007@nixpkgs.nixlore.dev>
References: <198007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198007#issuecomment-1294023503
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you open `code` from the shell you ran the command on?
`nix-shell` doesn't "install" programs the traditional way, it creates a temporary environment. You have (at least) two VS Code installed: the "regular" one (from `configuration.nix`), which is the one opened by launching it normally, and the one opened only by launching it inside the `nix-shell`.
Or maybe you had multiple instances of VS Code opened: Nix programs aren't sandboxed, and having different versions of VS Code open at the same time can cause problems with the extensions.

Anyway, I tested it myself, it seems to work fine.
![image](https://user-images.githubusercontent.com/40663462/198390401-a86cb3e4-8fbc-4d42-aaef-20e9b99383af.png)
