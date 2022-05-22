From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Sun, 22 May 2022 15:03:31 +0000
Message-ID: <173889.c1133915082@nixpkgs.nixlore.dev>
In-Reply-To: <173889@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#issuecomment-1133915082
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a regression with `github-runner` failing on some unit tests by adding `DOTNET_SYSTEM_GLOBALIZATION_PREDEFINED_CULTURES_ONLY=0` to dotnet's setup hook :+1: 

Now the only regression seems to be `jackett` silently failing after all unit tests succeed:
```
jackett> Test Run Successful.
jackett> Total tests: 124
jackett>      Passed: 124
jackett>  Total time: 2.5293 Seconds
error: builder for '/nix/store/1qhkpd6k9qm6wmv62nsr8y8m1gsknljg-jackett-0.20.709.drv' failed with exit code 1;
```
Not sure what's causing this.
