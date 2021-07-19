From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreterminal: init at 4.2.0
Date: Mon, 19 Jul 2021 18:45:21 +0000
Message-ID: <130334.rc672543767@nixpkgs.nixlore.dev>
In-Reply-To: <130334.r709863124@nixpkgs.nixlore.dev>
References: <130334@nixpkgs.nixlore.dev> <130334.r709863124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130334#discussion_r672543767
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/coreterminal/libcprime/default.nix b/pkgs/applications/terminal-emulators/coreterminal/libcprime/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libcprime";
> +  version = "4.2.2";
> +
> +  src = fetchzip {
> +    url = "https://gitlab.com/cubocore/${pname}/-/archive/v${version}/${pname}-v${version}.tar.gz";
> +    sha256 = "sha256-RywvFATA/+fDP/TR5QRWaJlDgy3EID//iVmrJcj3GXI=";
> +  };

```suggestion
  src = fetchFromGitLab {
    owner = "cubocore";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-RywvFATA/+fDP/TR5QRWaJlDgy3EID//iVmrJcj3GXI=";
  }
```
