From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Sat, 01 Apr 2023 14:15:21 +0000
Message-ID: <222254.rc1155116548@nixpkgs.nixlore.dev>
In-Reply-To: <222254.rc1152340147@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.rc1152340147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1155116548
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pname = "gnome_extensions_cli";
> +    inherit version;
> +    hash = "sha256-4eRVmG5lqK8ql9WpvXsf18znOt7kDSnpQnLfy73doy4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];

Hmm. That is failing.

Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.10.10, pytest-7.2.1, pluggy-1.0.0
rootdir: /build/gnome_extensions_cli-0.9.5
collected 0 items                                                              

============================ no tests ran in 0.01s =============================
/nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/95g2b3lqh6w76ybp0lsswpy3i1lharn0-gnome-extensions-cli-0.9.5.drv' failed with exit code 5;
       last 10 log lines:
       > Check whether the following modules can be imported: gnome_extensions_cli
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.10.10, pytest-7.2.1, pluggy-1.0.0
       > rootdir: /build/gnome_extensions_cli-0.9.5
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.01s =============================
       > /nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/95g2b3lqh6w76ybp0lsswpy3i1lharn0-gnome-extensions-cli-0.9.5.drv'.
