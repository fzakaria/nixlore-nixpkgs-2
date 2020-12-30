From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdm: 1.9.0.20170124 -> 2.0
Date: Wed, 30 Dec 2020 12:12:59 +0000
Message-ID: <107945.c752497915@nixpkgs.nixlore.dev>
In-Reply-To: <107945@nixpkgs.nixlore.dev>
References: <107945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107945#issuecomment-752497915
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package uses some very old convention, we can now use more modern and concise way.

Rewrite this:

```
let

   baseName = "fdm";
   version = "2.0";

 in

stdenv.mkDerivation {
  name = "${baseName}-${version}";
  src = fetchFromGitHub {
    owner = "nicm";
    repo = baseName;
    rev = "370b04f165b0bb2989be378bb7e66b14f042d3f9";
    sha256 = "0j2n271ni5wslgjq1f4zgz1nsvqjf895dxy3ij5c904bbp8ckcwq";
  };
```

into this:

```
stdenv.mkDerivation rec {
  pname = "fdm";
  version = "2.0";

  src = fetchFromGitHub {
    owner = "nicm";
    repo = pname;
    rev = version;
    sha256 = "0j2n271ni5wslgjq1f4zgz1nsvqjf895dxy3ij5c904bbp8ckcwq";
  };
```
