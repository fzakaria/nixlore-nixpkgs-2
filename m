From: "MatthewGentoo" <MatthewGentoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Thu, 25 Aug 2022 08:24:04 +0000
Message-ID: <186570.c1226941356@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1226941356
X-GitHub-Login: MatthewGentoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting libarcus to build with or without conan seems like a massive pain. :(

I'm trying to do this for another distro and it seems like the way to go is to throw away Conan. The CMake scripts require some patching because the casing of the Conan packages and the CMake find scripts is usually different, e.g. 
`/find_package/s/protobuf/Protobuf`.

We also need to add an install() command to actually install the libraries in a way that they can be found again.
