From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.8.28 -> 0.8.28-1
Date: Fri, 12 Feb 2021 19:41:14 +0000
Message-ID: <112821.c778411213@nixpkgs.nixlore.dev>
In-Reply-To: <112821@nixpkgs.nixlore.dev>
References: <112821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112821#issuecomment-778411213
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * warning: [attribute-typo](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md)
>       A likely typo in `PROTOC` argument was found, did you mean `src`?
>       Near pkgs/applications/blockchains/polkadot/default.nix:24:3:
>       ```
>          |
>       24 |   PROTOC = "${protobuf}/bin/protoc";
>          |   ^
>       ```

This one is correct. Just some env var we need to export for the build.

>     * warning: [unclear-gpl](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md)
>       `gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.
>       Near pkgs/applications/blockchains/polkadot/default.nix:38:5:
>       ```
>          |
>       38 |     license = licenses.gpl3;
>          |     ^
>       ```

Indeed, it should be `gpl3Only`.
