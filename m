From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP pythonPackages.pypdftk: init at 0.4
Date: Tue, 14 Jul 2020 23:52:48 +0000
Message-ID: <89941.c658468290@nixpkgs.nixlore.dev>
In-Reply-To: <89941@nixpkgs.nixlore.dev>
References: <89941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89941#issuecomment-658468290
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to evaluate pypdftk today so I gave this a try and spotted a few things. (It didn't ultimately appear to do what I needed, so I haven't given its functionality a good workout really).

1. The pypi package at this release/version doesn't include test.py
2. ~There's no corresponding tag/release on github, so I had to manually figure out which commit was equivalent. I asked at https://github.com/revolunet/pypdftk/issues/28 for a tag/release on github.~ They've since [tagged](https://github.com/revolunet/pypdftk/releases/tag/v0.4) this on GH, so if we wanted to stick to official releases we could probably use the tag and patch to disable the specific tests that fail (I don't still have this up, but IIRC it was only a couple).
3. Pypdftk needed a little help finding pdftk. I'm not sure if I did this "right", but I had to forcibly supply it to the tests via env and add it to propagatedBuildInputs for regular use.
4. The tests were broken at this commit/release anyways. They've been fixed in an unreleased commit (https://github.com/revolunet/pypdftk/commit/fb66dcf27c173d5c37562c1e65ada3ebf1462129), so if we want the tests to run we'll either need to use an unreleased commit or wait for upstream to cut a new release. (For the eagle-eyed, I'm not using this commit below. There's only 1 newer commit in master, and it didn't make much sense to me to stop 1 commit shy of current.)

I'm not sure that I've done everything correctly, either, but in case it helps move this forward, this is roughly where I ended up:
```nix
{ stdenv
, buildPythonPackage
, fetchFromGitHub
, python
, pdftk
}:

buildPythonPackage rec {
    pname = "pypdftk";
    version = "unstable-2020-05-29";

    # Using GH latest for now. Release 0.4 on pypi is:
    # - missing test.py
    # - tests were broken at this release anyways :P
    src = fetchFromGitHub {
      owner = "revolunet";
      repo = pname;
      rev = "6ddcc2efb083b6774265b7849bb5f48194fde11c";
      sha256 = "1g7dly946hm9zbsrs0w7354a5z0gi0a5agsaimbl18lbszkbmhkv";
    };

    propagatedBuildInputs = [ pdftk ];

    checkPhase = ''
      PDFTK_PATH=${pdftk}/bin/pdftk ${python.interpreter} test.py
    '';

    meta = with stdenv.lib; {
      description = "Python wrapper for PDFTK";
      homepage = "https://github.com/revolunet/pypdftk";
      license = licenses.bsd2;
      maintainers = with maintainers; [ cap ];
    };
}
```
