From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailsend-go: init at 1.0.10
Date: Fri, 19 Jan 2024 23:58:13 +0000
Message-ID: <252383.rc1460026978@nixpkgs.nixlore.dev>
In-Reply-To: <252383.patch.6d9ab33e8437@nixpkgs.nixlore.dev>
References: <252383@nixpkgs.nixlore.dev> <252383.patch.6d9ab33e8437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252383#discussion_r1460026978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailsend-go/default.nix b/pkgs/tools/networking/mailsend-go/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildGoModule {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;
> +    rev = "${rev-prefix}${version}";

```suggestion
buildGoModule rec {
  pname = "mailsend-go";
  version = "1.0.10";

  src = fetchFromGitHub {
    inherit "muquit";
    repo = "mailsend-go";
    rev = "v${version}";
```

Generally we do not structure packages like this and prefer simpler and less complex things if possible. For this simple package, we should do it like the suggestion
