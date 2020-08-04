From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME gtd app
Date: Tue, 04 Aug 2020 14:17:16 +0000
Message-ID: <93370.c668623619@nixpkgs.nixlore.dev>
In-Reply-To: <93370@nixpkgs.nixlore.dev>
References: <93370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93370#issuecomment-668623619
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do `git rebase --interactive master` and then delete the lines you do not want and then `git push --force`.

I ran the following in my Nixpkgs to add a checkout with your changes:

```bash
git fetch git@github.com:oyren/nixpkgs.git add-liblarch
git worktree add gtg -f FETCH_HEAD
cd gtg
```

It looks like the segfault was due to GTK tests requiring X server. Fixed that by running them in Xvfb:

```nix
{ stdenv
, fetchFromGitHub
, buildPythonPackage
, python
, pygobject3
, xvfb_run
, gobject-introspection
, gtk3
}:

buildPythonPackage rec {
  version = "3.0.1";
  pname = "liblarch";

  src = fetchFromGitHub {
    owner = "getting-things-gnome";
    repo = "liblarch";
    rev = "v${version}";
    sha256 = "0xv2mfvyzipbny3iz8vll77wsqxfwh28xj6bj1ff0l452waph45m";
  };

  checkInputs = [
    gobject-introspection # for setup hook
    gtk3
  ];

  propagatedBuildInputs = [
    pygobject3
  ];

  checkPhase = ''
    runHook preCheck

    ${xvfb_run}/bin/xvfb-run -s '-screen 0 800x600x24' \
      ${python.interpreter} nix_run_setup test

    runHook postCheck
  '';

  meta = with stdenv.lib; {
    description = "A python library built to easily handle data structure such are lists, trees and acyclic graphs";
    homepage = "https://github.com/getting-things-gnome/liblarch";
    downloadPage = "https://github.com/getting-things-gnome/liblarch/releases";
    license = licenses.lgpl3Only;
    maintainers = [ maintainers.dasj19 ];
    platforms = platforms.linux;
  };
}
```
