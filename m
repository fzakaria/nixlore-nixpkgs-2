From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 06:01:11 +0000
Message-ID: <102306.rc517809710@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r517809710
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CFNetwork/default.nix b/pkgs/development/python-modules/pyobjc-framework-CFNetwork/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ${python.interpreter} setup.py test --verbosity=3
> +  '';
> +
> +  preCheck = ''
> +    # testConstants in PyObjCTest.test_cfsocket.TestSocket returns: Segmentation fault: 11
> +    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
> +    # Remove Test which requires network
> +    rm PyObjCTest/test_cfhttpstream.py PyObjCTest/test_cfproxysupport.py PyObjCTest/test_cfhttpmessage.py

`pytestCheckHook`
