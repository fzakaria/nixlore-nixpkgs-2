From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.volume-mixer: add override to fix extension
Date: Wed, 12 Jan 2022 15:24:09 +0000
Message-ID: <154692.c1011157699@nixpkgs.nixlore.dev>
In-Reply-To: <154692@nixpkgs.nixlore.dev>
References: <154692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154692#issuecomment-1011157699
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not tested yet, but the changes look sane to me. I wonder though, whether this is crossing the line where a patch would be preferable over substitution. This would be a first, and I haven't thought about where to put the patches yet. Maybe put it at the top level with the extension ID as file name?

Sure I'll create a patch instead of the substitutes.

In case you want to test it, here is the overlay I'm currently using:
```nix
gnomeExtensions = super.gnomeExtensions // {
  volume-mixer = super.gnomeExtensions.volume-mixer.overrideAttrs (_: {
    postPatch = ''
      substituteInPlace "lib/utils/paHelper.js" \
        --replace "let PYTHON;" "let PYTHON = '${super.python3}/bin/python';" \
        --replace "const args = ['/usr/bin/env', python, paUtilPath, type];" "const args = [python, paUtilPath, type];"
      substituteInPlace "pautils/lib/libpulse.py" --replace "lib = CDLL('libpulse.so.0')" "lib = CDLL('${super.pulseaudio}/lib/libpulse.so.0');"
    '';
  });
};
```

----

Edit: Since I've switched to a patch, I also removed some unneeded logic to find the python path.
