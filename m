From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 11:28:45 +0000
Message-ID: <241717.rc1359859469@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359746597@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359746597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359859469
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +      --replace '_IMPORT_PATH=$BUILD_DIR/qml' '_IMPORT_PATH=$BUILD_DIR/qml:${qtQmlPaths}'
> +
> +    # statesaver test overrides XDG_RUNTIME_DIR with a custom path that it creates, in an attempt to ensure correct permissions
> +    # Ironically this causes a warning by Qt about the permissions being wrong (755 instead of 700), which the test suite treats as an error
> +    # Fix by setting the directory permissions
> +    sed -i \
> +      -e '/setenv("XDG_RUNTIME_DIR", testRuntimeDir.toUtf8()/a QFile::setPermissions(testRuntimeDir.toUtf8(), QFileDevice::ReadOwner | QFileDevice::WriteOwner | QFileDevice::ExeOwner);' \
> +      tests/unit/statesaver/tst_statesaver.cpp

It's possibly part of https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/9, at least according to the Debian patch. Will try to remember to submit it.
