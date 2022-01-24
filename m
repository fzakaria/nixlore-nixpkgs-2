From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Mon, 24 Jan 2022 07:18:45 +0000
Message-ID: <156096.rc790465198@nixpkgs.nixlore.dev>
In-Reply-To: <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r790465198
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -489,65 +516,120 @@ stdenv.mkDerivation {
> [...]
> +          replacement = "${coreutils}/bin/echo";
> +          where = [
> +            "man/systemd-analyze.xml"
> +            "man/systemd.service.xml"
> +            "src/analyze/test-verify.c"
> +            "src/test/test-env-file.c"
> +            "src/test/test-fileio.c"
> +            "test/test-execute/exec-systemcallfilter-failing2.service"

I don't think we should attempt to patch tests, there is no point beyond line-noise.
I changed the code to replace tests instead: https://github.com/NixOS/nixpkgs/pull/156438/files#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R595-R597
