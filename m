From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqtgraph: 0.12.1 -> 0.12.2 and enable tests
Date: Mon, 19 Jul 2021 12:40:07 +0000
Message-ID: <130560.rc672260010@nixpkgs.nixlore.dev>
In-Reply-To: <130560.patch.e6723a40b1de@nixpkgs.nixlore.dev>
References: <130560@nixpkgs.nixlore.dev> <130560.patch.e6723a40b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130560#discussion_r672260010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -1,26 +1,58 @@
> [...]
> +    export FONTCONFIG_FILE=${fontsConf}
>  
> -  pythonImportsCheck = [ "pyqtgraph" ];
> +    # disable 6 tests which try to clone https://github.com/pyqtgraph/test-data
> +    ${python.interpreter} test.py --pyqt5 \
> +      -k "not test_ImageItem and not test_ImageItem_axisorder \
> +      and not test_PlotCurveItem and not test_getArrayRegion \
> +      and not test_getArrayRegion_axisorder and not test_PolyLineROI"

Does pytestCheckHook not pick up the test entrypoint correctly, or why do you call it here manually?

If you want to disable tests, add them to `disabledTests`. If you need arbitrary arguments added to the pytest call, use `pytestFlagsArray`.
