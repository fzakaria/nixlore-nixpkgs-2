From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Thu, 08 Apr 2021 11:15:27 +0000
Message-ID: <105896.rc609584676@nixpkgs.nixlore.dev>
In-Reply-To: <105896.patch.858461a04545@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev> <105896.patch.858461a04545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r609584676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
> @@ -0,0 +1,12 @@
> +{ runCommandNoCC, installShellFiles, openssh }:
> +
> +runCommandNoCC "ssh-copy-id-${openssh.version}" {
> +  nativeBuildInputs = [ installShellFiles ];
> +  meta = openssh.meta // {

```suggestion
{ runCommandNoCC, openssh }:

runCommandNoCC "ssh-copy-id-${openssh.version}" {
  meta = openssh.meta // {
```
