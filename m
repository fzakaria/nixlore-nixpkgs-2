From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 18:59:53 +0000
Message-ID: <104712.rc589671648@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc589664603@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc589664603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589671648
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
> @@ -0,0 +1,26 @@
> [...]
> +, wfuzz
> +}:
> +
> +let
> +  shared = "wfuzz";
> +
> +in stdenv.mkDerivation rec {
> +  pname = "wfuzz";

I don't see why: everything is scoped under `wordlists`.
For consistency with the rest, I changed `nmap`'s `pname`.
