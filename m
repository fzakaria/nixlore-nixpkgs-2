From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird: run service as non-root user, add test for reload
Date: Sun, 27 Feb 2022 08:27:13 +0000
Message-ID: <162056.rc815405373@nixpkgs.nixlore.dev>
In-Reply-To: <162056.patch.6e389e63678f@nixpkgs.nixlore.dev>
References: <162056@nixpkgs.nixlore.dev> <162056.patch.6e389e63678f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162056#discussion_r815405373
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bird.nix b/nixos/tests/bird.nix
> @@ -110,6 +110,7 @@ makeTest {
>  
>      host1.wait_for_unit("bird2.service")
>      host2.wait_for_unit("bird2.service")
> +    host1.succeed("systemctl reload bird2.service")

`machine.systemctl` won't check the return value.
