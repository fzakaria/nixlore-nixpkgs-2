From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ksm: rewrite using systemd-tmpfiles
Date: Fri, 26 Feb 2021 21:03:57 +0000
Message-ID: <114464.rc583916565@nixpkgs.nixlore.dev>
In-Reply-To: <114464.patch.48052ca0dd19@nixpkgs.nixlore.dev>
References: <114464@nixpkgs.nixlore.dev> <114464.patch.48052ca0dd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114464#discussion_r583916565
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ksm.nix b/nixos/tests/ksm.nix
> @@ -0,0 +1,22 @@
> +import ./make-test-python.nix ({ pkgs, ...} :
> +
> +{
> +  name = "ksm";
> +  meta = with pkgs.lib.maintainers; {

```suggestion
import ./make-test-python.nix ({ lib, ...} :

{
  name = "ksm";
  meta = with lib.maintainers; {
```
