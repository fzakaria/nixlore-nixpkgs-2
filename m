From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: add version
Date: Thu, 25 Feb 2021 13:57:21 +0000
Message-ID: <114233.rc582851953@nixpkgs.nixlore.dev>
In-Reply-To: <114233.rc581917039@nixpkgs.nixlore.dev>
References: <114233@nixpkgs.nixlore.dev> <114233.rc581917039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114233#discussion_r582851953
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ticker/default.nix b/pkgs/applications/misc/ticker/default.nix
> @@ -1,18 +1,28 @@
> [...]
> +    repo = pname;
>      rev = "v${version}";
>      sha256 = "sha256-OA01GYp6E0zsEwkUUtvpmvl0y/YTXChl0pwIKozB4Qg=";
>    };
>  
>    vendorSha256 = "sha256-aUBj7ZGWBeWc71y1CWm/KCw+El5TwH29S+KxyZGH1Zo=";
>  
> +  buildFlagsArray = [

It would be good if the [documentation](https://nixos.org/manual/nixpkgs/unstable/#ssec-go-common-attributes) is updated as there is mentioned:

```bash
  buildFlagsArray = [
    "-ldflags=-X main.Version=${version} -X main.Commit=${version}"
  ];
```
and 

```bash
  buildFlagsArray = ''
    -ldflags=
    -X main.Version=${version}
    -X main.Commit=${version}
  '';
```
as examples. This one is also  broadly used:

```bash
  buildFlagsArray = [
    "-ldflags="
    "-s"
    "-w"
    "-X main.Version=${version}"
  ];
```
