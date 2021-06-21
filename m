From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radicale DecSync
Date: Mon, 21 Jun 2021 05:20:56 +0000
Message-ID: <124881.c864737005@nixpkgs.nixlore.dev>
In-Reply-To: <124881@nixpkgs.nixlore.dev>
References: <124881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124881#issuecomment-864737005
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this so far:
```nix
{ lib, python3Packages, radicale }:

python3Packages.buildPythonApplication rec {
  pname = "radicale-decsync";
  version = "1.2.2";

  src = python3Packages.fetchPypi {
    pname = "radicale-storage-decsync";
    inherit version;
    sha256 = "0000000000000000000000000000000000000000000000000000";
  };

  propagatedBuildInputs = [ python3Packages.libdecsync radicale ];

  meta = with lib; {
    description = "Radicale storage plugin to add synchronization using DecSync";
    homepage = "https://github.com/39aldo39/Radicale-DecSync";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [  ];
  };

}
``` 
Feel free to carry on with it and finish it, I'm going to work on other things.
