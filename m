From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Sat, 24 Oct 2020 12:45:57 +0000
Message-ID: <101547.rc511436167@nixpkgs.nixlore.dev>
In-Reply-To: <101547.patch.8d830311ecd5@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev> <101547.patch.8d830311ecd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#discussion_r511436167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lyricwikia/default.nix b/pkgs/development/python-modules/lyricwikia/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/enricobacis/lyricwikia";
> +    maintainers = [ maintainers.kmein ];
> +    description = "LyricWikia API for song lyrics";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +  };
> +}

```suggestion
{ stdenv, fetchPypi, buildPythonPackage, pytestrunner, six, beautifulsoup4, requests }:
buildPythonPackage rec {
  pname = "lyricwikia";
  version = "0.1.11";

  src = fetchPypi {
    inherit pname version;
    sha256 = "0l5lkvr3299x79i7skdiggp67rzgax3s00psd1zqkxfysq27jvc8";
  };

  buildInputs = [ pytestrunner ];
  propagatedBuildInputs = [ six beautifulsoup4 requests ];
  doCheck = false;

  meta = with stdenv.lib; {
    homepage = "https://github.com/enricobacis/lyricwikia";
    maintainers = [ maintainers.kmein ];
    description = "LyricWikia API for song lyrics";
    license = licenses.mit;
    platforms = platforms.all;
  };
}
```
