From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 22:51:08 +0000
Message-ID: <121061.rc622618535@nixpkgs.nixlore.dev>
In-Reply-To: <121061.r647701936@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev> <121061.r647701936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622618535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  disabled = python3.pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "nimbo-sh";
> +    repo = pname;
> +    sha256 = "0qagib2607qvp5fl71325qpyrpvfhgmk1zix0nbws91n6i3fzc6i";
> +    rev = version;

```suggestion
  version = "0.2.1";

  disabled = python3.pythonOlder "3.6";

  src = fetchFromGitHub {
    owner = "nimbo-sh";
    repo = pname;
    sha256 = "0qagib2607qvp5fl71325qpyrpvfhgmk1zix0nbws91n6i3fzc6i";
    rev = "$v{version}";
```
