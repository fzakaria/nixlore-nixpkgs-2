From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: init at 1.0
Date: Wed, 12 Jan 2022 18:13:37 +0000
Message-ID: <154785.rc783326056@nixpkgs.nixlore.dev>
In-Reply-To: <154785.patch.768523dd4327@nixpkgs.nixlore.dev>
References: <154785@nixpkgs.nixlore.dev> <154785.patch.768523dd4327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154785#discussion_r783326056
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-drawio-filter/default.nix b/pkgs/tools/misc/pandoc-drawio-filter/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonApplication {
> +  name = "pandoc-drawio-filter";
> +  version = tag;
> +
> +  src = fetchFromGitHub {
> +    owner = "tfc";
> +    repo = "pandoc-drawio-filter";
> +    rev = tag;

```suggestion
buildPythonApplication rec {
  pname = "pandoc-drawio-filter";
  version = "1.0";

  src = fetchFromGitHub {
    owner = "tfc";
    repo = "pandoc-drawio-filter";
    rev = version;
```

Thanks for adding a tag, I was going to say that it's preferred, yes.
