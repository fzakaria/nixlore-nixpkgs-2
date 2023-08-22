From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QGIS 3.28 -> QGIS 3.32.2
Date: Tue, 22 Aug 2023 23:34:15 +0000
Message-ID: <250571.rc1302297121@nixpkgs.nixlore.dev>
In-Reply-To: <250571.rc1301304555@nixpkgs.nixlore.dev>
References: <250571@nixpkgs.nixlore.dev> <250571.rc1301304555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250571#discussion_r1302297121
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/fix-qsci.patch b/pkgs/applications/gis/qgis/fix-qsci.patch
> @@ -0,0 +1,14 @@
> [...]
> +--- a/python/CMakeLists.txt
> ++++ b/python/CMakeLists.txt
> +@@ -355,7 +355,7 @@ if(WITH_QSCIAPI)
> +   add_custom_command(
> +     OUTPUT "${QGIS_PYTHON_PAP_FILE}"
> +     DEPENDS "${QGIS_PYTHON_API_FILE}"
> +-    COMMAND ${_python} "${APIS_SRC_DIR}/generate_console_pap.py" -platform offscreen "${QGIS_PYTHON_PAP_FILE}" "${APIS_SRC_DIR}" "${APIS_OUT_DIR}"
> ++    COMMAND ${_python} "${APIS_SRC_DIR}/generate_console_pap.py" -platform offscreen "${QGIS_PYTHON_PAP_FILE}" "${APIS_SRC_DIR}" "${APIS_OUT_DIR}"

Ok so this was a result of me experimenting with different platform types and is now redundant.
