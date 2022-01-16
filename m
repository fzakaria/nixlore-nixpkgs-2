From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 8.0.6 -> 8.1.0
Date: Sun, 16 Jan 2022 21:02:24 +0000
Message-ID: <154717.rc785494100@nixpkgs.nixlore.dev>
In-Reply-To: <154717.rc785329099@nixpkgs.nixlore.dev>
References: <154717@nixpkgs.nixlore.dev> <154717.rc785329099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154717#discussion_r785494100
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -8,17 +8,17 @@
>  , xdg-utils
>  , nixosTests
>  
> -, withRoleTester ? true
> +, withRoleTester ? !stdenv.isDarwin

Role tester is not a unit test-only component (the name might have confused you). You can [read more about it here](https://goteleport.com/blog/testing-access-datalog/).

Looks like the darwin build was successful on ofborg. Do you have any additional information? I'm afraid I do not have a darwin machine to debug on.
