From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: init -> 0.4.16
Date: Sun, 29 Aug 2021 11:12:53 +0000
Message-ID: <136091.rc697998522@nixpkgs.nixlore.dev>
In-Reply-To: <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
References: <136091@nixpkgs.nixlore.dev> <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136091#discussion_r697998522
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "nhentai";
> +  version = "0.4.16";
> +  src = pythonPackages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-2lzrQqUx3lPM+OAUO/SwT+fAuG7kWmUnTACNUiP7d1M=";
> +  };
> +  propagatedBuildInputs = with pythonPackages; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
