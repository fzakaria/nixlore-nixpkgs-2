From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sat, 11 Dec 2021 14:32:09 +0000
Message-ID: <150251.rc767159969@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251#discussion_r767159969
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/IPy/default.nix b/pkgs/development/python-modules/IPy/default.nix
> @@ -1,12 +1,14 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "edeca741dea2d54aca568fa23740288c3fe86c0f3ea700344571e9ef14a7cc1a";
> +  src = fetchFromGitHub {
> +     owner = "autocracy";
> +     repo = "python-ipy";
> +     rev = "IPy-1.01";

I don't maintain Python stuff in Nixpkgs so cannot properly review this PR.

But... maybe the following way is more preferred? (and same for other packages)

```suggestion
     rev = "IPy-${version}";
```
