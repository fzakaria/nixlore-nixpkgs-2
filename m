From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: QGIS
Date: Mon, 21 Aug 2023 13:57:44 +0000
Message-ID: <248239.c1686386993@nixpkgs.nixlore.dev>
In-Reply-To: <248239@nixpkgs.nixlore.dev>
References: <248239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248239#issuecomment-1686386993
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @timlinux , sorry for not replying sooner, but I just returned from my vacation and I am just catching up on notifications. I am very excited to see you interested in Nix.
> 
> I was trying to update QGIS in #224805 ,but as you saw, I failed there. Yes, it looks like that QGIS can't find `offscreen` for some reason. I'll try to set `QT_QPA_PLATFORM_PLUGIN_PATH` and will see if it helps.
> 
> Do you have any update since your last comment ?
> 
> BTW, you are very welcome to join Nix Geospatial Team.

Hi @imincik 

Thanks very much. So I will share my updates soon, but I have still been hacking away trying to make things work. I am looking at three variants:

* LTR (all builds with Python bindings as the pap builder predates the addition of QApplication base class)
* Latest without python - for those who dont care about plugins e.g.. just want to look at 3d data or GIS projects. Also provides a better security profile since it cannot run arbitrary code as you can when python is enabled.
* Latest with python - currenly without the QSCIAPI files (compiled with WITH_QSCIAPI=False) which bypasses the issue described in this ticket.

I don't know if there is any broader appeal of the without python variant, but I would probable suggest merging in my WITH_QSCIAPI=False changed version for now since it is a better outcome than having no latest release available at all. We can just annotate this caveat in a README in the interim.

I'll put another update here soon with the link to the actual changes and eventually offer a PR.

For the longer term fix, I need the help of someone who understands nix better because, from what I can make out, the ``python/CMakeLists.txt``  file needs to call this generate_console_pap.py with the proper Qt platform plugins available to it.

``
367     COMMAND ${_python} "${APIS_SRC_DIR}/generate_console_pap.py" -platform offscreen "${QGIS_PYTHON_PAP_FILE}" "${APIS_SRC_DIR}" "${APIS_OUT_DIR}"
``
