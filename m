From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elvish: properly set buildinfo via `ldflags`
Date: Sun, 02 Jan 2022 22:02:37 +0000
Message-ID: <153035.rc777258198@nixpkgs.nixlore.dev>
In-Reply-To: <153035.patch.fae46e66a5df@nixpkgs.nixlore.dev>
References: <153035@nixpkgs.nixlore.dev> <153035.patch.fae46e66a5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153035#discussion_r777258198
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
> @@ -33,5 +33,18 @@ buildGoModule rec {
>  
>    passthru = {
>      shellPath = "/bin/elvish";
> +    tests = runCommand "${pname}-buildinfo-test" {} ''

Can it be converted to a installCheckPhase test?
