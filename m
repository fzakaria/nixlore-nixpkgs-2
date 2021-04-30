From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo_c: 0.11.1 -> 0.17.1
Date: Fri, 30 Apr 2021 12:33:44 +0000
Message-ID: <120906.rc623841110@nixpkgs.nixlore.dev>
In-Reply-To: <120906.patch.a9d6bc1cdb98@nixpkgs.nixlore.dev>
References: <120906@nixpkgs.nixlore.dev> <120906.patch.a9d6bc1cdb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120906#discussion_r623841110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/createrepo_c/fix-python-install-path.patch b/pkgs/tools/package-management/createrepo_c/fix-python-install-path.patch
> @@ -1,11 +1,11 @@
> [...]
> +
>  -EXECUTE_PROCESS(COMMAND ${PYTHON_EXECUTABLE} -c "from sys import stdout; from distutils import sysconfig; stdout.write(sysconfig.get_python_lib(True))" OUTPUT_VARIABLE PYTHON_INSTALL_DIR)
>  +SET(PYTHON_INSTALL_DIR "@PYTHON_INSTALL_DIR@")
>   INCLUDE_DIRECTORIES (${PYTHON_INCLUDE_PATH})
> - 
> - MESSAGE(STATUS "Python install dir is ${PYTHON_INSTALL_DIR}")
> +
> + MESSAGE(STATUS "Python install dir is ${PYTHON_INSTALL_DIR}")

Please add the final new line back.
