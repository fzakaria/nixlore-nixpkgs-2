From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: Add an abstraction to fetch Go modules
Date: Mon, 31 May 2021 20:16:57 +0000
Message-ID: <124993.c851668731@nixpkgs.nixlore.dev>
In-Reply-To: <124993@nixpkgs.nixlore.dev>
References: <124993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124993#issuecomment-851668731
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit more into this and realized that fetching Go modules is already possible via a "hack" (I was expecting that a workaround would look much worse and wasn't sure if there's something like `modRoot`):
```
boringsslGoModules = (buildGoModule {
  inherit pname version;
  inherit src;
  modRoot = "vendor/boringssl";
  vendorSha256 = "0w690j49mhd1ssrf8ls47s5q5y5v1pnjmnvcyyxk5nfjadcmbq97";
}).go-modules;
```

The following seemed to work: https://github.com/primeos/nixpkgs/commit/b12e2e6db2deeead032728ce8dd2a0b7b8847900
