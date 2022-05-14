From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashdeep: fix build (for ZHF)
Date: Sat, 14 May 2022 20:43:08 +0000
Message-ID: <173051.rc873072856@nixpkgs.nixlore.dev>
In-Reply-To: <173051.patch.1cf46adf353b@nixpkgs.nixlore.dev>
References: <173051@nixpkgs.nixlore.dev> <173051.patch.1cf46adf353b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173051#discussion_r873072856
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashdeep/default.nix b/pkgs/tools/security/hashdeep/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0m2b042ndikavmplv3qjdhfj44hl1h8car83c192xi9nv5ahi7mf";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +        url = "https://github.com/jessek/hashdeep/commit/6ef69a26126ee4e69a25392fd456b8a66c51dffd.patch";

```suggestion
        name = "fix-cpp-defect-report-1512.patch";
        url = "https://github.com/jessek/hashdeep/commit/6ef69a26126ee4e69a25392fd456b8a66c51dffd.patch";
```

Otherwise we end up with loads of anonymous patches floating around.
