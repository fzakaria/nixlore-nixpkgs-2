From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redo-c: 0.2 -> 20200906
Date: Tue, 08 Sep 2020 09:59:19 +0000
Message-ID: <97403.rc484799028@nixpkgs.nixlore.dev>
In-Reply-To: <97403.patch.da382f565704@nixpkgs.nixlore.dev>
References: <97403@nixpkgs.nixlore.dev> <97403.patch.da382f565704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97403#discussion_r484799028
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/redo-c/default.nix b/pkgs/development/tools/build-managers/redo-c/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "20200906";
>  
>    src = fetchFromGitHub {
>      owner = "leahneukirchen";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "11wc2sgw1ssdm83cjdc6ndnp1bv5mzhbw7njw47mk7ri1ic1x51b";
> +    rev = "3a3f0056f357b4fa2b9f725725806d370395ff39";

would you mind using `patches` instead?
```
patches = [
  # Fix non implicit job lease detection. Remove with the next release.
  (fetchpatch {
    url = "https://github.com/leahneukirchen/redo-c/commit/3a3f0056f357b4fa2b9f725725806d370395ff39.patch";
    sha256 = "...";
  })
];
```
