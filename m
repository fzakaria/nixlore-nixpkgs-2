From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains{,-ng}: swap priority 4 and 5 in get_config_path
Date: Tue, 11 Oct 2022 14:06:46 +0000
Message-ID: <195368.rc992376289@nixpkgs.nixlore.dev>
In-Reply-To: <195368.patch.9bd52cf47cf3@nixpkgs.nixlore.dev>
References: <195368@nixpkgs.nixlore.dev> <195368.patch.9bd52cf47cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195368#discussion_r992376289
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>      sha256 = "083xdg6fsn8c2ns93lvy794rixxq8va6jdf99w1z0xi4j7f1nyjw";
>    };
>  
> +  patches = [ ./swap-priority-4-and-5-in-get_config_path.patch ];

```suggestion
  patches = [
    # https://github.com/NixOS/nixpkgs/issues/136093
    ./swap-priority-4-and-5-in-get_config_path.patch
  ];
```
