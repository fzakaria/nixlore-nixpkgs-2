From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Maintain poetry2nix within nixpkgs
Date: Wed, 08 Mar 2023 11:43:52 +0000
Message-ID: <219087.c1460034995@nixpkgs.nixlore.dev>
In-Reply-To: <219087@nixpkgs.nixlore.dev>
References: <219087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219087#issuecomment-1460034995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't do that because:
- the code contains parts of (semi-)auto generated code and meta information about old releases and python versions. In nixpkgs we only support the two latest python versions and definitely not old package releases where it makes no sense (my favorite example cryptography)
- the project encourages vendoring through lock files which is the opposite of what a distro tries to achieve and promotes outdated and insecure dependency versions (eg cryptography)
- potential use of IFD which is banned in nixpkgs
- disagreements between the developer and the python maintainers
- disinterest and discouragement by the python maintainers to co-maintain it and use it within nixpkgs 

I am against moving the development. 

---

> isnt this what you are requesting? https://github.com/NixOS/nixpkgs/tree/10e51cdc0456f1d5c8a00f026c384f0e81126538/pkgs/development/tools/poetry2nix/poetry2nix

My wish would be to remove that vendored directory. In their own repo the developers can do whatever them pleases but encouraging such a vendoring style in nixpkgs is unproductive and shouldn't get popular. We have the same problem with yarn2nix which should be moved out of nixpkgs.
