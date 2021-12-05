From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Sun, 05 Dec 2021 05:44:11 +0000
Message-ID: <148593.rc762513965@nixpkgs.nixlore.dev>
In-Reply-To: <148593.patch.d6cc0ad96e0a@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.patch.d6cc0ad96e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r762513965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +        url = "${baseUrl}/sgx-linux/${versionTag}/prebuilt_ae_${versionTag}.tar.gz";
> +        hash = "sha256-nGKZEpT2Mx0DLgqjv9qbZqBt1pQaSHcnA0K6nHma3sk";
> +      };
> +      dcap = rec {
> +        version = "1.11";
> +        filename = "prebuilt_dcap_${version}.tar.gz";
> +        prebuilt = fetchurl {
> +          url = "${baseUrl}/sgx-dcap/${version}/linux/${filename}";

```suggestion
      ae.prebuilt = fetchurl {
        url = "https://download.01.org/intel-sgx/sgx-linux/${versionTag}/prebuilt_ae_${versionTag}.tar.gz";
        hash = "sha256-nGKZEpT2Mx0DLgqjv9qbZqBt1pQaSHcnA0K6nHma3sk";
      };
      dcap = rec {
        version = "1.11";
        filename = "prebuilt_dcap_${version}.tar.gz";
        prebuilt = fetchurl {
          url = "https://download.01.org/intel-sgx/sgx-dcap/${version}/linux/${filename}";
```
That url is unlikely to change and now you can simply click on the click to see other downloads.
