From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] librem-ec-acpi: init at 0.9.1
Date: Thu, 05 Aug 2021 10:49:48 +0000
Message-ID: <132706.rc683343901@nixpkgs.nixlore.dev>
In-Reply-To: <132706.patch.015095ebc203@nixpkgs.nixlore.dev>
References: <132706@nixpkgs.nixlore.dev> <132706.patch.015095ebc203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132706#discussion_r683343901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/librem-ec-acpi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  passthru.moduleName = "librem_ec_acpi";
> +
> +  src = fetchFromGitLab {
> +    owner = "nicole.faerber";
> +    repo = "librem-ec-acpi-dkms";
> +    rev = version;
> +    inherit sha256;

```suggestion
in
stdenv.mkDerivation {
  name = "librem-ec-acpi-module-${version}-${kernel.version}";

  passthru.moduleName = "librem_ec_acpi";

  src = fetchFromGitLab {
    owner = "nicole.faerber";
    repo = "librem-ec-acpi-dkms";
    rev = version;
    sha256 = "0jmm9h607f7k20yassm6af9mh5l00yih5248wwv4i05bd68yw3p5";
```
