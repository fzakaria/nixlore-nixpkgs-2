From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: chef-workstation
Date: Thu, 21 Sep 2023 22:01:22 +0000
Message-ID: <222067.c1730356712@nixpkgs.nixlore.dev>
In-Reply-To: <222067@nixpkgs.nixlore.dev>
References: <222067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222067#issuecomment-1730356712
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to package `omnibus` for this, but the problem is that I am not sure how does it recognize programs specified on `config/software`, as I'm getting a:
```
I could not find a software named `pkg-name' in any of the software locations:
/build/source/omnibus/config/software
```

I have curl on the nativeBuildInputs (shown below), but it is not being recognized:
```
{ lib
, stdenv
, fetchFromGitHub
, substituteAll
, omnibus
, curl
}:

stdenv.mkDerivation rec {
  pname = "chef-workstation";
  version = "23.9.1049";

  src = fetchFromGitHub {
    owner = "chef";
    repo = "chef-workstation";
    rev = version;
    hash = "sha256-u0bDOXcJggPt+4VWAIq1xNnRofGZKXIp54aqbCgg4qk=";
  };

  nativeBuildInputs = [
    curl
    omnibus
  ];

  patches = [
    ./0001-omnibus-setup.patch
  ];

  preBuild = ''
    export HOME="$(mktemp -d)"
    cd omnibus
    substituteInPlace kitchen.yml \
      --replace "install_dir:         /opt/chef-workstation" "install_dir:         $out/opt/chef-workstation"
  '';

  buildPhase = ''
    runHook preBuild

    curl --help #Works
    omnibus build chef-workstation #Throws 'I could not find a software named `curl' in any of the software locations'

    runHook postBuild
  '';
}
```

Any help appreciated
