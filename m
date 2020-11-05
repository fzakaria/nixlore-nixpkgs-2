From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 05:59:46 +0000
Message-ID: <102306.rc517809252@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.a69c5effa846@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.a69c5effa846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r517809252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-AddressBook/default.nix b/pkgs/development/python-modules/pyobjc-framework-AddressBook/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
> +    # Test removed because it requires network:
> +    # an error occurred while attempting to obtain endpoint for listener 'HostCallsAuxiliary': Connection interrupted
> +    rm PyObjCTest/test_abpersonview.py
> +
> +    # Test removed because it likely requires network:
> +    # AssertionError: None is not an instance of <objective-c class ABAddressBook at 0x7fff96826300>
> +    rm PyObjCTest/test_abaddressbookc.py

Also use `pytestCheckHook` here.
