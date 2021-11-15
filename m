From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] imapsync: 1.727 -> 2.140
Date: Mon, 15 Nov 2021 12:10:52 +0000
Message-ID: <128462.rc749269541@nixpkgs.nixlore.dev>
In-Reply-To: <128462.patch.ce75072b80cf@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev> <128462.patch.ce75072b80cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462#discussion_r749269541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
> @@ -1,35 +1,67 @@
> [...]
> -  src = fetchurl {
> -    url = "https://releases.pagure.org/imapsync/imapsync-${version}.tgz";
> -    sha256 = "1axacjw2wyaphczfw3kfmi5cl83fyr8nb207nks40fxkbs8q5dlr";
> +  version = "2.140";
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "${pname}-${version}";

```suggestion
    rev = "imapsync-${version}";
```
Substituting pname a lot makes the code harder to understand.
