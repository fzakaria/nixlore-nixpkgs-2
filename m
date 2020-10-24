From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Sat, 24 Oct 2020 12:46:18 +0000
Message-ID: <101547.rc511436285@nixpkgs.nixlore.dev>
In-Reply-To: <101547.r516275041@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev> <101547.r516275041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#discussion_r511436285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spotify-cli-linux/default.nix b/pkgs/development/python-modules/spotify-cli-linux/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = "https://pwittchen.github.io/spotify-cli-linux/";
> +    maintainers = [ maintainers.kmein ];
> +    description = "A command line interface to Spotify on Linux.";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +  };
> +}

```suggestion
{ stdenv, buildPythonApplication, fetchPypi, isPy3k, lyricwikia, dbus-python }:
buildPythonApplication rec {
  pname = "spotify-cli-linux";
  version = "1.6.0";

  src = fetchPypi {
    inherit pname version;
    sha256 = "0slyc3jfrj3rwq8rv6p5aqkw487aw7a87kmf1fb6n4vnvcf08v7w";
  };

  disabled = !isPy3k;
  propagatedBuildInputs = [ lyricwikia dbus-python ];
  doCheck = false;

  meta = with stdenv.lib; {
    homepage = "https://pwittchen.github.io/spotify-cli-linux/";
    maintainers = [ maintainers.kmein ];
    description = "A command line interface to Spotify on Linux.";
    license = licenses.gpl3;
    platforms = platforms.linux;
  };
}
```

Also only works on Python3.
