From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scilla: 1.2.4 -> 1.2.7
Date: Sat, 15 Jul 2023 20:09:30 +0000
Message-ID: <243596.rc1264551635@nixpkgs.nixlore.dev>
In-Reply-To: <243596.patch.ea7c05b9837e@nixpkgs.nixlore.dev>
References: <243596@nixpkgs.nixlore.dev> <243596.patch.ea7c05b9837e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243596#discussion_r1264551635
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/scilla/default.nix b/pkgs/tools/security/scilla/default.nix
> @@ -5,16 +5,25 @@
> [...]
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        # Network access required
> +        "TestIPToHostname"
> +      ];
> +    in
> +    [ "-skip" "${builtins.concatStringsSep "|" skippedTests}" ];

this seems a bit unnecessary

```suggestion
  checkFlags = [
    # requires network access
    "-skip=TestIPToHostname"
  ];
```
