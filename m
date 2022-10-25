From: "merijnb" <merijnb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dissallow underscore in python pkg attribute
Date: Tue, 25 Oct 2022 20:24:06 +0000
Message-ID: <197228.rc1004931419@nixpkgs.nixlore.dev>
In-Reply-To: <197228.rc1004413496@nixpkgs.nixlore.dev>
References: <197228@nixpkgs.nixlore.dev> <197228.rc1004413496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197228#discussion_r1004931419
X-GitHub-Login: merijnb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8225,7 +8225,7 @@ with pkgs;
>  
>    kexec-tools = callPackage ../os-specific/linux/kexec-tools { };
>  
> -  keepkey_agent = with python3Packages; toPythonApplication keepkey_agent;

Good point, and the python module needed fixing as well:

```
  keepkey-agent = with python3Packages; toPythonApplication keepkey_agent;
  trezor-agent = with python3Packages; toPythonApplication trezor_agent;
  ledger-agent = with python3Packages; toPythonApplication ledger_agent;
```
