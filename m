From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp-to-telegram: init at 2f1167e
Date: Tue, 09 Feb 2021 14:36:24 +0000
Message-ID: <98933.rc572935738@nixpkgs.nixlore.dev>
In-Reply-To: <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev> <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933#discussion_r572935738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/smtp-to-telegram/default.nix b/pkgs/servers/mail/smtp-to-telegram/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildGoModule rec {
> +  name = "smtp-to-telegram";
> +  rev = "8092fc365b902d160d3e3de6ceb7ca67a17392d0";
> +  vendorSha256 = "sha256-q7v2IQqWHap4JSmRcXjSI6aWb3kF/tA1dk5NXWBeytE=";
> +
> +  src = fetchFromGitHub {
> +    inherit rev;

```suggestion
  pname = "smtp-to-telegram";
  version = "unstable-XXXX-XX-XX";

  vendorSha256 = "sha256-q7v2IQqWHap4JSmRcXjSI6aWb3kF/tA1dk5NXWBeytE=";

  src = fetchFromGitHub {
    rev = "8092fc365b902d160d3e3de6ceb7ca67a17392d0";
```
XXXX-XX-XX should be the date of the commit.

Also vendorSha could be moved after src to be in a logical order.
