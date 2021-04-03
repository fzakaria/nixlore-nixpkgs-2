From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run time closure of duplicity includes mesa drivers
Date: Sat, 03 Apr 2021 15:54:40 +0000
Message-ID: <118410.c812884141@nixpkgs.nixlore.dev>
In-Reply-To: <118410@nixpkgs.nixlore.dev>
References: <118410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118410#issuecomment-812884141
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other surprising observations:
1. `propagatedBuildInputs = [ pyobject3.out ];` means exactly the same as `propagatedBuildInputs = [ pyobject3 ];`.  So you always have a dependency on the C headers of a python extension, whether you want them or not.
2. Adding `outputs = [ "out" "dev" ];` to duplicity breaks the python wrapper.
