From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests: avoid some broken ones, fix some others
Date: Wed, 12 Oct 2022 11:04:11 +0000
Message-ID: <195505.rc993313710@nixpkgs.nixlore.dev>
In-Reply-To: <195505.patch.8a45db4fb92f@nixpkgs.nixlore.dev>
References: <195505@nixpkgs.nixlore.dev> <195505.patch.8a45db4fb92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195505#discussion_r993313710
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
> @@ -191,5 +191,5 @@ in
>    firefox = { error = "Security Risk"; };
>    chromium = { error = "not private"; };
>    qutebrowser = { args = "-T"; error = "Certificate error"; };
> -  midori = { error = "Security"; };
> +  #midori = { error = "Security"; }; # time out after a couple hours

Ah, thank you for pinging. There's a new tab feature that interferes with the test. You can fix it by:
```suggestion
  midori = { args = "-p"; error = "Security"; };
```
