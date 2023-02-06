From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Mon, 06 Feb 2023 11:03:31 +0000
Message-ID: <214869.rc1097236099@nixpkgs.nixlore.dev>
In-Reply-To: <214869.patch.540252d00ee1@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev> <214869.patch.540252d00ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#discussion_r1097236099
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
> +    ${tailwindcss}/bin/tailwindcss --help > $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "Command-line tool for the CSS framework with composable CSS classes";
> +    homepage = "https://tailwindcss.com/blog/standalone-cli";
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
