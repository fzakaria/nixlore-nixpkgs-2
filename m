From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victor-mono: Move LICENSE.txt to fonts directory
Date: Fri, 04 Nov 2022 21:49:34 +0000
Message-ID: <199485.rc1014488531@nixpkgs.nixlore.dev>
In-Reply-To: <199485.rc1014440598@nixpkgs.nixlore.dev>
References: <199485@nixpkgs.nixlore.dev> <199485.rc1014440598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199485#discussion_r1014488531
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -21,6 +21,7 @@ fetchzip {
>  
>      mv $out/OTF $out/share/fonts/opentype
>      mv $out/TTF $out/share/fonts/truetype
> +    mv $out/LICENSE.txt $out/share/fonts/$name-LICENSE.txt

I think the following satisfies

> appropriate machine-readable metadata fields within text or
binary files as long as those fields can be easily viewed by the use

```json
artturin@nixos ~ % nix eval "nixpkgs#victor-mono.meta.license" --json | jq
{
  "deprecated": false,
  "free": true,
  "fullName": "SIL Open Font License 1.1",
  "redistributable": true,
  "shortName": "ofl",
  "spdxId": "OFL-1.1",
  "url": "https://spdx.org/licenses/OFL-1.1.html"
}
```
