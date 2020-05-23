From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable nixpkgs.php install error "error: this derivation has bad 'meta.outputsToInstall'"
Date: Sat, 23 May 2020 21:48:24 +0000
Message-ID: <88690.c633144815@nixpkgs.nixlore.dev>
In-Reply-To: <88690@nixpkgs.nixlore.dev>
References: <88690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88690#issuecomment-633144815
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on your machine you already have a `php` installed and you seem to try installing another php-derivation as well which leads to conflicts in your profile.

Unfortunately I cannot reproduce the issue in a docker-container. I'm using `nixos/nix` as well at the following state:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.12, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixpkgs-20.03pre194957.bef773ed53f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

As already noted in the bug-report template, this can be retrieved using `nix-info`. Please provide this kind of information and optionally try to upgrade the nix-channel in your container.
