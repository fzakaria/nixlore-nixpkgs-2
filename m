From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreterminal: init at 4.2.0
Date: Mon, 19 Jul 2021 18:42:08 +0000
Message-ID: <130334.rc672541681@nixpkgs.nixlore.dev>
In-Reply-To: <130334.patch.ff1f9c11349d@nixpkgs.nixlore.dev>
References: <130334@nixpkgs.nixlore.dev> <130334.patch.ff1f9c11349d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130334#discussion_r672541681
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/coreterminal/default.nix b/pkgs/applications/terminal-emulators/coreterminal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +mkDerivation rec {
> +  pname = "coreterminal";
> +  version = "4.2.0";
> +
> +  src = fetchzip {
> +    url = "https://gitlab.com/cubocore/coreapps/${pname}/-/archive/v${version}/${pname}-v${version}.tar.gz";
> +    sha256 = "sha256-YXs6VTem3AaK4n1DYwKP/jqNuf09Srn2THHyJJnArlc=";
> +  };

```suggestion
src = fetchFromGitLab {
    owner = "cubocore/coreapps";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-YXs6VTem3AaK4n1DYwKP/jqNuf09Srn2THHyJJnArlc=";
  };
```
