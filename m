From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 06:14:47 +0000
Message-ID: <102306.rc517813612@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.8541763b574c@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.8541763b574c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r517813612
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-iTunesLibrary/default.nix b/pkgs/development/python-modules/pyobjc-framework-iTunesLibrary/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    # testConstants in PyObjCTest.test_cfsocket.TestSocket returns: Segmentation fault: 11
> +    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
> +    # Remove Test which is probably missing a sdk check
> +    substituteInPlace PyObjCTest/test_itlibmediaitem.py \
> +      --replace 'def testConstants_missing(self):' 'def disabled_testConstants_missing(self):'

pytestCheckHook.
