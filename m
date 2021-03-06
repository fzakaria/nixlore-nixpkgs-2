From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Sat, 06 Mar 2021 17:43:49 +0000
Message-ID: <115218.c791998049@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-791998049
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have isolated the `libcxxabi` include issue to the following expression:

```
clangStdenv.mkDerivation {
    name = "filament";
    src = fetchFromGitHub {
      owner = "intel-isl";
      repo = "filament";
      rev = "13ad8e25289cb173a4f8e71e85cb4e0d026eacdc";
      sha256 = "1pq7cfws4k8havcb589mw8smwgl3hnkw7ignrmw8n0s2wp2zjgnv";
      fetchSubmodules = true;
    };

    buildInputs = [ python ninja xorg.libXi libGLU cmake libcxx libcxxabi ];
  };
```
