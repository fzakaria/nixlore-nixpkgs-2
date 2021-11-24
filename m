From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Wed, 24 Nov 2021 22:44:37 +0000
Message-ID: <147189.rc756463882@nixpkgs.nixlore.dev>
In-Reply-To: <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev> <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#discussion_r756463882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +  propagatedBuildInputs = [ pexpect pyyaml openssh ];
> +  meta = with lib; {
> +    description = "Bring your favorite shell wherever you go through the ssh";
> +    homepage = "https://github.com/xxh/xxh";
> +    license = licenses.bsd2;
> +    maintainers = [ maintainers.pasqui23 ];
> +  };

```suggestion
{ lib, fetchFromGitHub, buildPythonApplication, pexpect, pyyaml, openssh }:

buildPythonApplication rec{
  pname = "xxh";
  version = "0.8.7";

  src = fetchFromGitHub {
    owner = pname;
    repo = pname;
    rev = version;
    hash = "sha256-AKfiFBaV8DC/Z7Bc+ZpwcJor/mzYomUaQKKobKXICn4=";
  };

  propagatedBuildInputs = [ pexpect pyyaml openssh ];

  meta = with lib; {
    description = "Bring your favorite shell wherever you go through the ssh";
    homepage = "https://github.com/xxh/xxh";
    license = licenses.bsd2;
    maintainers = [ maintainers.pasqui23 ];
  };
```
Please take a look at the whitespace. We don't need to cram everything.
