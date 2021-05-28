From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Fri, 28 May 2021 23:52:05 +0000
Message-ID: <124055.rc641858365@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641858365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plausible.nix b/nixos/tests/plausible.nix
> @@ -0,0 +1,46 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {
> +  name = "plausible";
> +  meta = with pkgs.stdenv.lib.maintainers; {

```suggestion
  meta = with lib.maintainers; {
```

If we already pass in lib we can use it to make the variables shorter.
