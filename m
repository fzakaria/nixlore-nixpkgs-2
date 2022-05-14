From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redpanda: fix linux build
Date: Sat, 14 May 2022 03:37:28 +0000
Message-ID: <172964.rc872922851@nixpkgs.nixlore.dev>
In-Reply-To: <172964.patch.6d67dbf8a1dd@nixpkgs.nixlore.dev>
References: <172964@nixpkgs.nixlore.dev> <172964.patch.6d67dbf8a1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172964#discussion_r872922851
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
> @@ -4,13 +4,21 @@ let
>    version = "21.11.15";
>    platform = if stdenv.isLinux then "linux" else "darwin";
>    arch = if stdenv.isAarch64 then "arm" else "amd";
> +  sha256s = {
> +    darwin.amd = "sha256-Yf4O7lVcf+nmb0wFTx7jLjUSmdAItoUfPlkhHveI9UY=";
> +    # TODO if you have this aarch, feel free to submit a PR for the sha256
> +    darwin.arm = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

```suggestion
    darwin.arm = "sha256-vKfFBheDZtvcbg0zbj3rqUEQczZvySuGuM3RopnDJG8=";
```
