From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.authheaders: remove backport ipaddress
Date: Mon, 30 May 2022 07:37:04 +0000
Message-ID: <175415.rc884511423@nixpkgs.nixlore.dev>
In-Reply-To: <175415.patch.9b5f0f914b79@nixpkgs.nixlore.dev>
References: <175415@nixpkgs.nixlore.dev> <175415.patch.9b5f0f914b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175415#discussion_r884511423
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
> @@ -11,12 +11,12 @@ buildPythonPackage rec {
>      sha256 = "sha256-90rOvu+CbHtammrMDZpPx7rIboIT2X/jL1GtfjpmuOk=";
>    };
>  
> -  propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix2 ]
> -                          ++ lib.optional isPy27 ipaddress;
> +  propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix2 ];
>  
>    meta = {

```suggestion
  meta = with lib; {
```
otherwise maintainers is undefined
