From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbswitch: unbreak on 5.18
Date: Wed, 29 Jun 2022 23:48:05 +0000
Message-ID: <175162.rc910494473@nixpkgs.nixlore.dev>
In-Reply-To: <175162.rc884896859@nixpkgs.nixlore.dev>
References: <175162@nixpkgs.nixlore.dev> <175162.rc884896859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175162#discussion_r910494473
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
> @@ -13,18 +14,14 @@ stdenv.mkDerivation {
> [...]
>    patches = [
>      (fetchpatch {
> -      url = "https://github.com/Bumblebee-Project/bbswitch/pull/102.patch";
> -      sha256 = "1lbr6pyyby4k9rn2ry5qc38kc738d0442jhhq57vmdjb6hxjya7m";
> -    })
> -    (fetchpatch {
> -      url = "https://github.com/Bumblebee-Project/bbswitch/pull/196.patch";
> -      sha256 = "02ihy3piws7783qbm9q0mb9s18ipn5ckdy1iar74xn31qjrsn99n";

* PR 196 is applied upstream, in the `develop` branch that this PR switches to.
* PR 102 was rejected, the actual issue is `https://github.com/Bumblebee-Project/bbswitch/issues/112`, and can be worked around via `acpi_osi=Linux`
